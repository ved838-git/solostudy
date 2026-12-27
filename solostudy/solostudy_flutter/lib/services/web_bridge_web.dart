import 'dart:convert';
import 'dart:js_interop';

import 'web_bridge.dart';

@JS('calmAudio')
external _CalmAudioJS? get _calmAudio;

@JS('calmPickPdf')
external JSPromise<JSString?> _calmPickPdf();

@JS('calmFocusGuard')
external _CalmFocusGuardJS? get _calmFocusGuard;

extension type _CalmAudioJS._(JSObject _) implements JSObject {
  external void setCallbacks(JSFunction onProgress, JSFunction onEnded);
  external void load(
    JSString? audioBase64,
    JSString fallbackText,
    JSString language,
  );
  external void play();
  external void pause();
  external void stop();
  external void rewind10s();
  external void rewind(JSNumber seconds);
  external void seek(JSNumber seconds);
}

extension type _CalmFocusGuardJS._(JSObject _) implements JSObject {
  external JSPromise<JSString?> start(
    JSFunction onDistracted,
    JSFunction onFatigue,
    JSFunction onStatus,
  );
  external void stop();
}

void setAudioCallbacks({
  required void Function(double currentTime, double duration, bool isPlaying)
  onProgress,
  required void Function() onEnded,
}) {
  final audio = _calmAudio;
  if (audio == null) return;

  audio.setCallbacks(
    ((JSNumber cur, JSNumber dur, JSBoolean playing) {
      onProgress(cur.toDartDouble, dur.toDartDouble, playing.toDart);
    }).toJS,
    (() {
      onEnded();
    }).toJS,
  );
}

void loadAudio({
  String? audioBase64,
  required String fallbackText,
  required String language,
}) {
  _calmAudio?.load(audioBase64?.toJS, fallbackText.toJS, language.toJS);
}

void playAudio() => _calmAudio?.play();
void pauseAudio() => _calmAudio?.pause();
void stopAudio() => _calmAudio?.stop();
void rewindAudio10s() => _calmAudio?.rewind10s();
void rewindAudioSeconds(double seconds) => _calmAudio?.rewind(seconds.toJS);
void seekAudio(double seconds) => _calmAudio?.seek(seconds.toJS);

Future<PickedPdfFile?> pickPdfFile() async {
  final raw = await _calmPickPdf().toDart;
  if (raw == null) return null;
  final jsonStr = raw.toDart;
  if (jsonStr.isEmpty) return null;

  final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
  final fileName = decoded['fileName']?.toString() ?? 'study.pdf';
  final b64 = decoded['base64']?.toString() ?? '';
  if (b64.isEmpty) return null;

  return PickedPdfFile(fileName: fileName, bytes: base64Decode(b64));
}

Future<String?> startFocusGuard({
  required void Function() onDistracted,
  required void Function() onFatigue,
  void Function(String status)? onStatus,
}) async {
  final guard = _calmFocusGuard;
  if (guard == null) {
    return 'Focus Guard script is still initializing. Please try again in a moment.';
  }
  final err = await guard
      .start(
        (() => onDistracted()).toJS,
        (() => onFatigue()).toJS,
        ((JSString status) => onStatus?.call(status.toDart)).toJS,
      )
      .toDart;
  return err?.toDart;
}

void stopFocusGuard() {
  _calmFocusGuard?.stop();
}
