import 'web_bridge.dart';

void setAudioCallbacks({
  required void Function(double currentTime, double duration, bool isPlaying)
  onProgress,
  required void Function() onEnded,
}) {}

void loadAudio({
  String? audioBase64,
  required String fallbackText,
  required String language,
}) {}

void playAudio() {}
void pauseAudio() {}
void stopAudio() {}
void rewindAudio10s() {}
void rewindAudioSeconds(double seconds) {}
void seekAudio(double seconds) {}

Future<PickedPdfFile?> pickPdfFile() async => null;

Future<String?> startFocusGuard({
  required void Function() onDistracted,
  required void Function() onFatigue,
  void Function(String status)? onStatus,
}) async => 'Focus Guard runs locally in the browser on Web.';

void stopFocusGuard() {}
