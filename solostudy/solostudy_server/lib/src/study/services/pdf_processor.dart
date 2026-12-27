import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// Represents a density-scored semantic study chunk extracted from a PDF.
class ProcessedChunk {
  final int chunkIndex;
  final String text;
  final int wordCount;
  final String density; // 'low' | 'medium' | 'high'
  final double densityScore;

  const ProcessedChunk({
    required this.chunkIndex,
    required this.text,
    required this.wordCount,
    required this.density,
    required this.densityScore,
  });
}

/// Extracts text from English study PDFs, chunks into 300-450 word micro-sprints,
/// and scores Concept Density for adaptive panic-proof pacing.
class PdfProcessor {
  static const int minChunkWords = 300;
  static const int targetChunkWords = 380;
  static const int maxChunkWords = 450;

  /// Full PDF processing pipeline:
  /// 1. Extracts text (via Gemini 2.5 Flash multimodal PDF reader if an API key
  ///    is available, falling back to pure-Dart PDF stream extraction).
  /// 2. Cleans excessive whitespace.
  /// 3. Splits on sentence boundaries into 300-450 word chunks.
  /// 4. Scores Concept Density per 100 words (`low`, `medium`, `high`).
  static Future<List<ProcessedChunk>> processPdf(
    Uint8List pdfBytes, {
    String? geminiApiKey,
  }) async {
    if (pdfBytes.isEmpty) {
      throw ArgumentError('Uploaded PDF is empty.');
    }

    String extractedText = '';

    // 1. Try Gemini multimodal PDF extraction first when API key is configured.
    // This handles complex layouts, math formulas, tables, and scanned PDFs
    // with zero native C dependencies on Serverpod Cloud.
    if (geminiApiKey != null && geminiApiKey.trim().isNotEmpty) {
      try {
        extractedText = await _extractTextWithGemini(
          pdfBytes,
          geminiApiKey.trim(),
        );
      } catch (_) {
        // Fall through to local pure-Dart extraction.
      }
    }

    // 2. Local pure-Dart PDF text extraction fallback (handles uncompressed &
    // FlateDecode PDF streams offline and during tests).
    if (extractedText.trim().length < 20) {
      extractedText = extractTextPureDart(pdfBytes);
    }

    final cleaned = cleanText(extractedText);
    if (cleaned.isEmpty) {
      throw StateError(
        'Could not extract readable text from this PDF. If it is a scanned '
        'image-only PDF, please configure GEMINI_API_KEY so CalmStudy AI can '
        'read it visually.',
      );
    }

    return chunkAndScoreText(cleaned);
  }

  /// Cleans excessive whitespace and normalizes line breaks while keeping
  /// sentence structure intact.
  static String cleanText(String raw) {
    return raw
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .replaceAll(RegExp(r'-\n(?=[a-z])'), '') // rejoin hyphenated wraps
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .replaceAll(RegExp(r'\n{2,}'), '\n')
        .replaceAll('\n', ' ')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  /// Splits cleaned text into semantic 300-450 word chunks on sentence
  /// boundaries and scores Concept Density for each chunk.
  static List<ProcessedChunk> chunkAndScoreText(String cleanedText) {
    final normalized = cleanText(cleanedText);
    if (normalized.isEmpty) return const [];

    final sentences = _splitIntoSentences(normalized);
    final rawChunks = <String>[];

    final currentSentences = <String>[];
    var currentWords = 0;

    for (final sentence in sentences) {
      final sentenceWords = _countWords(sentence);
      if (sentenceWords == 0) continue;

      // Handle unusually long single sentences (> maxChunkWords) by splitting
      // cleanly on word boundaries.
      if (sentenceWords > maxChunkWords) {
        if (currentSentences.isNotEmpty) {
          rawChunks.add(currentSentences.join(' ').trim());
          currentSentences.clear();
          currentWords = 0;
        }
        final words = sentence.split(RegExp(r'\s+'));
        for (var i = 0; i < words.length; i += targetChunkWords) {
          final end = (i + targetChunkWords > words.length)
              ? words.length
              : i + targetChunkWords;
          rawChunks.add(words.sublist(i, end).join(' '));
        }
        continue;
      }

      final wouldExceedMax =
          currentWords + sentenceWords > maxChunkWords &&
          currentWords >= minChunkWords;
      final reachedIdealBoundary =
          currentWords >= targetChunkWords &&
          currentWords + sentenceWords > maxChunkWords - 20;

      if (currentSentences.isNotEmpty &&
          (wouldExceedMax || reachedIdealBoundary)) {
        rawChunks.add(currentSentences.join(' ').trim());
        currentSentences.clear();
        currentWords = 0;
      }

      currentSentences.add(sentence);
      currentWords += sentenceWords;

      if (currentWords >= maxChunkWords) {
        rawChunks.add(currentSentences.join(' ').trim());
        currentSentences.clear();
        currentWords = 0;
      }
    }

    if (currentSentences.isNotEmpty) {
      final remainder = currentSentences.join(' ').trim();
      final remainderWords = _countWords(remainder);
      // Merge tiny trailing fragments into the previous chunk if it fits within
      // a reasonable cap, avoiding 20-word orphan chunks.
      if (rawChunks.isNotEmpty &&
          remainderWords < 100 &&
          _countWords(rawChunks.last) + remainderWords <= maxChunkWords + 40) {
        rawChunks[rawChunks.length - 1] = '${rawChunks.last} $remainder';
      } else {
        rawChunks.add(remainder);
      }
    }

    return List<ProcessedChunk>.generate(rawChunks.length, (index) {
      final chunkText = rawChunks[index];
      final wordCount = _countWords(chunkText);
      final score = calculateDensityScore(chunkText);
      final density = classifyDensity(score);
      return ProcessedChunk(
        chunkIndex: index,
        text: chunkText,
        wordCount: wordCount,
        density: density,
        densityScore: score,
      );
    });
  }

  /// Calculates Concept Density per 100 words using mathematical/technical
  /// symbols (`=`, `+`, `-`, `*`, `/`, `%`, `∑`, `∫`), numeric tokens, and
  /// complex words (> 10 characters).
  static double calculateDensityScore(String text) {
    final words = _extractWords(text);
    if (words.isEmpty) return 0.0;

    var indicators = 0;

    // 1. Math & operator indicators
    final symbolMatches = RegExp(r'[=+\-*/%∑∫]').allMatches(text);
    indicators += symbolMatches.length;

    // 2. Numbers / quantitative figures
    final numberMatches = RegExp(r'\b\d+(?:\.\d+)?\b').allMatches(text);
    indicators += numberMatches.length;

    // 3. Long/technical vocabulary (> 10 alphabetic characters)
    for (final word in words) {
      final alphaOnly = word.replaceAll(RegExp(r'[^A-Za-z]'), '');
      if (alphaOnly.length > 10) {
        indicators += 1;
      }
    }

    return (indicators / words.length) * 100.0;
  }

  /// Classifies Concept Density:
  /// - `high` if score >= 18
  /// - `medium` if 10 <= score < 18
  /// - `low` if score < 10
  static String classifyDensity(double score) {
    if (score >= 18.0) return 'high';
    if (score >= 10.0) return 'medium';
    return 'low';
  }

  static List<String> _splitIntoSentences(String text) {
    final matches = RegExp(r'[^.!?]+(?:[.!?]+|$)').allMatches(text);
    return matches
        .map((m) => m.group(0)?.trim() ?? '')
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static List<String> _extractWords(String text) {
    return text
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
  }

  static int _countWords(String text) => _extractWords(text).length;

  /// Uses Gemini 2.5 Flash's native multimodal PDF support to extract clean text
  /// across all pages (including formulas and scanned notes).
  static Future<String> _extractTextWithGemini(
    Uint8List pdfBytes,
    String apiKey,
  ) async {
    final model =
        Platform.environment['GEMINI_MODEL']?.trim().isNotEmpty == true
        ? Platform.environment['GEMINI_MODEL']!.trim()
        : 'gemini-3.5-flash-lite';
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/'
      '$model:generateContent?key=$apiKey',
    );

    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'text':
                  'Extract all readable study text from this PDF faithfully '
                  'in page order. Keep mathematical formulas, headings, and '
                  'definitions intact as plain text. Do not summarize, omit, '
                  'or add commentary—output only the extracted text.',
            },
            {
              'inline_data': {
                'mime_type': 'application/pdf',
                'data': base64Encode(pdfBytes),
              },
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.0,
      },
    });

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: body,
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Gemini PDF extraction failed (${response.statusCode}): '
        '${response.body}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) return '';

    final parts =
        ((candidates.first as Map<String, dynamic>)['content']
            as Map<String, dynamic>?)?['parts'] as List<dynamic>?;
    if (parts == null) return '';

    return parts
        .map((p) => (p as Map<String, dynamic>)['text']?.toString() ?? '')
        .join('\n')
        .trim();
  }

  /// Pure-Dart fallback PDF text extractor supporting uncompressed and
  /// FlateDecode content streams (PDF `Tj` and `TJ` text operators).
  static String extractTextPureDart(Uint8List pdfBytes) {
    final raw = latin1.decode(pdfBytes, allowInvalid: true);
    final extracted = StringBuffer();

    // If someone uploaded plain UTF-8 text disguised or simple text content
    if (!raw.startsWith('%PDF')) {
      final asUtf8 = utf8.decode(pdfBytes, allowMalformed: true).trim();
      if (_looksReadable(asUtf8)) return asUtf8;
    }

    // 1. Scan all stream ... endstream blocks
    var searchOffset = 0;
    while (true) {
      final streamStart = raw.indexOf('stream', searchOffset);
      if (streamStart == -1) break;

      var dataStart = streamStart + 6;
      if (dataStart < raw.length && raw.codeUnitAt(dataStart) == 13) {
        dataStart++; // \r
      }
      if (dataStart < raw.length && raw.codeUnitAt(dataStart) == 10) {
        dataStart++; // \n
      }

      final streamEnd = raw.indexOf('endstream', dataStart);
      if (streamEnd == -1) break;

      searchOffset = streamEnd + 9;

      // Trim trailing EOL before endstream
      var dataEnd = streamEnd;
      while (dataEnd > dataStart &&
          (raw.codeUnitAt(dataEnd - 1) == 10 ||
              raw.codeUnitAt(dataEnd - 1) == 13)) {
        dataEnd--;
      }

      final slice = pdfBytes.sublist(dataStart, dataEnd);
      String? contentText;

      // Try zlib/FlateDecode decompression first
      try {
        final inflated = zlib.decode(slice);
        contentText = latin1.decode(inflated, allowInvalid: true);
      } catch (_) {
        // Not compressed — inspect raw stream
        contentText = latin1.decode(slice, allowInvalid: true);
      }

      if (contentText.contains('BT') &&
          (contentText.contains('Tj') || contentText.contains('TJ'))) {
        final textFromStream = _extractPdfTextOperators(contentText);
        if (textFromStream.isNotEmpty) {
          extracted.writeln(textFromStream);
        }
      }
    }

    // 2. Fallback: scan top-level uncompressed BT...ET blocks outside streams
    if (extracted.isEmpty && raw.contains('BT')) {
      extracted.write(_extractPdfTextOperators(raw));
    }

    return extracted.toString().trim();
  }

  static String _extractPdfTextOperators(String streamContent) {
    final buffer = StringBuffer();

    // Extract text from array operator: [(Hello) -20 ( world)] TJ
    final tjArrayRegex = RegExp(r'\[(.*?)\]\s*TJ', dotAll: true);
    for (final match in tjArrayRegex.allMatches(streamContent)) {
      final inner = match.group(1) ?? '';
      final literalRegex = RegExp(r'\(((?:\\.|[^\\)])*)\)');
      for (final lit in literalRegex.allMatches(inner)) {
        buffer.write(_unescapePdfLiteral(lit.group(1) ?? ''));
      }
      buffer.write(' ');
    }

    // Extract text from simple string operator: (Hello world) Tj
    final tjSimpleRegex = RegExp(r'\(((?:\\.|[^\\)])*)\)\s*(?:Tj|\x27)');
    for (final match in tjSimpleRegex.allMatches(streamContent)) {
      buffer.write(_unescapePdfLiteral(match.group(1) ?? ''));
      buffer.write(' ');
    }

    return buffer.toString().trim();
  }

  static String _unescapePdfLiteral(String input) {
    return input
        .replaceAll(r'\n', '\n')
        .replaceAll(r'\r', ' ')
        .replaceAll(r'\t', ' ')
        .replaceAll(r'\(', '(')
        .replaceAll(r'\)', ')')
        .replaceAll(r'\\', r'\');
  }

  static bool _looksReadable(String text) {
    if (text.isEmpty) return false;
    final printable = RegExp(r'[A-Za-z0-9\s.,;:!?()\-+=/*%]')
        .allMatches(text)
        .length;
    return printable / text.length > 0.75;
  }
}
