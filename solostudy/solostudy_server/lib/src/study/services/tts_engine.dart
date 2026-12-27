import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

/// Result of synthesizing spoken audio for a study chunk.
class TtsResult {
  final String? filename;
  final Uint8List? audioBytes;
  final String engine; // 'edge-tts' | 'browser-fallback'

  const TtsResult({
    this.filename,
    this.audioBytes,
    required this.engine,
  });
}

/// Pure-Dart Microsoft Edge Neural Text-to-Speech synthesizer.
/// Generates natural regional-language MP3 files and caches them in
/// `audio_cache/` with zero Python dependencies (ready for Serverpod Cloud).
class TtsEngine {
  static const Map<String, String> voiceMap = {
    'Hindi': 'hi-IN-SwaraNeural',
    'English': 'en-IN-NeerjaNeural',
    'Bengali': 'bn-IN-TanishaaNeural',
    'Tamil': 'ta-IN-PallaviNeural',
    'Telugu': 'te-IN-ShrutiNeural',
    'Marathi': 'mr-IN-AarohiNeural',
  };

  static const String _defaultVoice = 'en-IN-NeerjaNeural';
  static const String _trustedClientToken = '6A5AA1D4EAFF4E9FB37E23D68491D6F4';
  static const String _chromiumFullVersion = '130.0.2849.68';
  static const String _secMsGecVersion = '1-$_chromiumFullVersion';
  static const String _wsBaseUrl =
      'wss://speech.platform.bing.com/consumer/speech/synthesize/readaloud/edge/v1';

  static final Directory audioCacheDir = Directory('audio_cache');

  static String voiceForLanguage(String language) =>
      voiceMap[language] ?? _defaultVoice;

  /// Synthesizes [text] in [language] to `audio_cache/{fileId}.mp3`.
  /// Falls back cleanly to `browser-fallback` if Edge TTS is unreachable.
  static Future<TtsResult> synthesizeSpeech({
    required String text,
    required String language,
    required String fileId,
  }) async {
    final safeFileId = fileId.replaceAll(RegExp(r'[^a-zA-Z0-9_\-]'), '_');
    final filename = '$safeFileId.mp3';

    if (!audioCacheDir.existsSync()) {
      audioCacheDir.createSync(recursive: true);
    }

    final file = File('${audioCacheDir.path}${Platform.pathSeparator}$filename');
    if (file.existsSync() && file.lengthSync() > 512) {
      return TtsResult(
        filename: filename,
        audioBytes: await file.readAsBytes(),
        engine: 'edge-tts',
      );
    }

    final cleanText = text.trim();
    if (cleanText.isEmpty) {
      return const TtsResult(engine: 'browser-fallback');
    }

    try {
      final voice = voiceForLanguage(language);
      final bytes = await _synthesizeEdgeWs(cleanText, voice)
          .timeout(const Duration(seconds: 25));

      if (bytes.length > 512) {
        await file.writeAsBytes(bytes, flush: true);
        return TtsResult(
          filename: filename,
          audioBytes: bytes,
          engine: 'edge-tts',
        );
      }
    } catch (_) {
      // Gracefully fall back to client-side Web Speech API so audio never blocks study.
    }

    return const TtsResult(engine: 'browser-fallback');
  }

  /// Reads a cached MP3 file safely by filename (prevents path traversal).
  static File? getCachedAudioFile(String filename) {
    final sanitized = filename.replaceAll(RegExp(r'[^a-zA-Z0-9_\-.]'), '');
    if (sanitized.isEmpty ||
        sanitized.contains('..') ||
        !sanitized.endsWith('.mp3')) {
      return null;
    }
    final file = File(
      '${audioCacheDir.path}${Platform.pathSeparator}$sanitized',
    );
    return file.existsSync() ? file : null;
  }

  static Future<Uint8List> _synthesizeEdgeWs(String text, String voice) async {
    final connectionId = const Uuid().v4().replaceAll('-', '');
    final secMsGec = _generateSecMsGec();
    final url =
        '$_wsBaseUrl?TrustedClientToken=$_trustedClientToken'
        '&Sec-MS-GEC=$secMsGec'
        '&Sec-MS-GEC-Version=$_secMsGecVersion'
        '&ConnectionId=$connectionId';

    final ws = await WebSocket.connect(
      url,
      headers: {
        'Pragma': 'no-cache',
        'Cache-Control': 'no-cache',
        'Origin': 'chrome-extension://jdiccldimpdaibmpdkjnbmckianbfold',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
            '(KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36 Edg/130.0.0.0',
        'Accept-Encoding': 'gzip, deflate, br',
        'Accept-Language': 'en-US,en;q=0.9',
      },
    );

    final audioBuilder = BytesBuilder(copy: false);
    final completer = Completer<Uint8List>();

    final timestamp = _rfc1123Timestamp();

    ws.listen(
      (dynamic message) {
        if (message is String) {
          if (message.contains('Path:turn.end')) {
            if (!completer.isCompleted) {
              completer.complete(audioBuilder.takeBytes());
            }
            ws.close();
          }
        } else if (message is List<int>) {
          final bytes = message is Uint8List
              ? message
              : Uint8List.fromList(message);
          if (bytes.length > 2) {
            final headerLen = (bytes[0] << 8) | bytes[1];
            final audioStart = 2 + headerLen;
            if (audioStart < bytes.length) {
              final headerText = latin1.decode(
                bytes.sublist(2, audioStart),
                allowInvalid: true,
              );
              if (headerText.contains('Path:audio')) {
                audioBuilder.add(bytes.sublist(audioStart));
              }
            }
          }
        }
      },
      onError: (Object error) {
        if (!completer.isCompleted) {
          completer.completeError(error);
        }
      },
      onDone: () {
        if (!completer.isCompleted) {
          completer.complete(audioBuilder.takeBytes());
        }
      },
    );

    // 1. Send speech synthesis config
    final configMsg =
        'X-Timestamp:$timestamp\r\n'
        'Content-Type:application/json; charset=utf-8\r\n'
        'Path:speech.config\r\n\r\n'
        '{"context":{"synthesis":{"audio":{"metadataoptions":{'
        '"sentenceBoundaryEnabled":"false","wordBoundaryEnabled":"false"},'
        '"outputFormat":"audio-24khz-48kbitrate-mono-mp3"}}}}\r\n';
    ws.add(configMsg);

    // 2. Send SSML request (slightly calmer rate -4% for exam-eve comfort)
    final requestId = const Uuid().v4().replaceAll('-', '');
    final escapedText = _escapeXml(text);
    final ssml =
        "<speak version='1.0' xmlns='http://www.w3.org/2001/10/synthesis' xml:lang='en-US'>"
        "<voice name='$voice'>"
        "<prosody pitch='+0Hz' rate='-4%' volume='+0%'>$escapedText</prosody>"
        '</voice></speak>';

    final ssmlMsg =
        'X-RequestId:$requestId\r\n'
        'Content-Type:application/ssml+xml\r\n'
        'X-Timestamp:${timestamp}Z\r\n'
        'Path:ssml\r\n\r\n'
        '$ssml';
    ws.add(ssmlMsg);

    return completer.future;
  }

  /// Generates Microsoft Edge Read Aloud's Sec-MS-GEC SHA-256 token.
  static String _generateSecMsGec() {
    // Windows epoch offset (1601-01-01 to 1970-01-01 in seconds)
    const winEpoch = 11644473600;
    final nowSeconds = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    var ticks = nowSeconds + winEpoch;
    ticks -= ticks % 300; // round down to nearest 5-minute window
    final ticksIn100Ns = ticks * 10000000;
    final strToHash = '$ticksIn100Ns$_trustedClientToken';
    return sha256.convert(ascii.encode(strToHash)).toString().toUpperCase();
  }

  static String _rfc1123Timestamp() {
    final now = DateTime.now().toUtc();
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    String two(int n) => n.toString().padLeft(2, '0');
    return '${days[now.weekday - 1]} ${months[now.month - 1]} ${two(now.day)} '
        '${now.year} ${two(now.hour)}:${two(now.minute)}:${two(now.second)} '
        'GMT+0000 (Coordinated Universal Time)';
  }

  static String _escapeXml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}
