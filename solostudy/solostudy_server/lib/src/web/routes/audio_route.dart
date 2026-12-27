import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../../study/services/tts_engine.dart';

/// Serves cached neural TTS MP3 audio files at `GET /api/audio/<filename>`.
class AudioRoute extends Route {
  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    final segments = request.url.pathSegments;
    final filename = segments.isNotEmpty ? segments.last : '';
    final file = TtsEngine.getCachedAudioFile(filename);

    if (file == null) {
      return Response.notFound(
        body: Body.fromString('Audio file not found.'),
      );
    }

    final bytes = await file.readAsBytes();
    return Response.ok(
      body: Body.fromData(
        bytes,
        mimeType: MimeType('audio', 'mpeg'),
      ),
    );
  }
}
