import 'dart:typed_data';

import 'web_bridge_stub.dart' if (dart.library.js_interop) 'web_bridge_web.dart'
    as impl;

class PickedPdfFile {
  final String fileName;
  final Uint8List bytes;

  const PickedPdfFile({required this.fileName, required this.bytes});
}

class CalmWebBridge {
  static void setAudioCallbacks({
    required void Function(double currentTime, double duration, bool isPlaying)
    onProgress,
    required void Function() onEnded,
  }) => impl.setAudioCallbacks(onProgress: onProgress, onEnded: onEnded);

  static void loadAudio({
    String? audioBase64,
    required String fallbackText,
    required String language,
  }) => impl.loadAudio(
    audioBase64: audioBase64,
    fallbackText: fallbackText,
    language: language,
  );

  static void playAudio() => impl.playAudio();
  static void pauseAudio() => impl.pauseAudio();
  static void stopAudio() => impl.stopAudio();
  static void rewindAudio10s() => impl.rewindAudio10s();
  static void rewindAudioSeconds(double seconds) =>
      impl.rewindAudioSeconds(seconds);
  static void seekAudio(double seconds) => impl.seekAudio(seconds);

  static Future<PickedPdfFile?> pickPdfFile() => impl.pickPdfFile();

  static Future<String?> startFocusGuard({
    required void Function() onDistracted,
    required void Function() onFatigue,
    void Function(String status)? onStatus,
  }) => impl.startFocusGuard(
    onDistracted: onDistracted,
    onFatigue: onFatigue,
    onStatus: onStatus,
  );

  static void stopFocusGuard() => impl.stopFocusGuard();
}
