import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'services/ai_engine.dart';
import 'services/pdf_processor.dart';
import 'services/tts_engine.dart';

/// Main CalmStudy AI Serverpod endpoint (`client.study`).
/// Persists study sessions, density-scored chunks, and AI/TTS cache in PostgreSQL.
class StudyEndpoint extends Endpoint {
  /// Health probe for client and server diagnostics.
  Future<Map<String, String>> health(Session session) async {
    return {
      'status': 'ok',
      'service': 'CalmStudy AI',
      'geminiConfigured': (AiEngine.resolveApiKey(session) != null).toString(),
    };
  }

  /// Uploads an English study PDF, extracts & chunks text (300-450 words),
  /// scores Concept Density (`low`, `medium`, `high`), and persists everything
  /// in PostgreSQL.
  Future<UploadPdfResponse> uploadPdf(
    Session session,
    String fileName,
    ByteData pdfBytes,
  ) async {
    final trimmedName = fileName.trim();
    if (trimmedName.isEmpty || !trimmedName.toLowerCase().endsWith('.pdf')) {
      throw ArgumentError('Please upload a valid .pdf file.');
    }

    final bytes = pdfBytes.buffer.asUint8List(
      pdfBytes.offsetInBytes,
      pdfBytes.lengthInBytes,
    );
    if (bytes.isEmpty) {
      throw ArgumentError('Uploaded PDF file is empty.');
    }

    final apiKey = AiEngine.resolveApiKey(session);
    final processedChunks = await PdfProcessor.processPdf(
      bytes,
      geminiApiKey: apiKey,
    );

    return _persistSession(
      session: session,
      fileName: trimmedName,
      chunks: processedChunks,
    );
  }

  /// Creates a study session directly from pasted English study text or a
  /// built-in sample lecture (useful for instant demos without a PDF file).
  Future<UploadPdfResponse> uploadStudyText(
    Session session,
    String title,
    String rawText,
  ) async {
    final cleaned = PdfProcessor.cleanText(rawText);
    if (cleaned.isEmpty) {
      throw ArgumentError('Study text cannot be empty.');
    }

    final processedChunks = PdfProcessor.chunkAndScoreText(cleaned);
    final safeTitle = title.trim().isEmpty ? 'Study Notes.pdf' : title.trim();

    return _persistSession(
      session: session,
      fileName: safeTitle,
      chunks: processedChunks,
    );
  }

  /// Retrieves metadata for an existing study session by [sessionId].
  Future<UploadPdfResponse?> getSession(
    Session session,
    String sessionId,
  ) async {
    final studySession = await StudySession.db.findFirstRow(
      session,
      where: (t) => t.sessionKey.equals(sessionId),
    );
    if (studySession == null) return null;

    final chunks = await StudyChunk.db.find(
      session,
      where: (t) => t.sessionKey.equals(sessionId),
      orderBy: (t) => t.chunkIndex,
    );

    return UploadPdfResponse(
      sessionId: studySession.sessionKey,
      fileName: studySession.fileName,
      totalChunks: studySession.totalChunks,
      chunksMeta: chunks
          .map(
            (c) => ChunkMeta(
              chunkIndex: c.chunkIndex,
              density: c.density,
              wordCount: c.wordCount,
            ),
          )
          .toList(),
    );
  }

  /// Generates (or returns cached) analogy-first native-language explanation,
  /// adaptive confidence/exam Q&A, and neural TTS audio for a specific chunk.
  Future<StudyChunkResponse> generateStudyChunk(
    Session session,
    String sessionId,
    int chunkIndex,
    String language,
  ) async {
    final safeLang = AiEngine.supportedLanguages.contains(language)
        ? language
        : 'English';

    final chunk = await StudyChunk.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionKey.equals(sessionId) & t.chunkIndex.equals(chunkIndex),
    );
    if (chunk == null) {
      throw StateError(
        'Study chunk #$chunkIndex not found for session "$sessionId".',
      );
    }

    // 1. Check PostgreSQL cache first so revisiting chunks is instant.
    final cached = await StudyChunkCache.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionKey.equals(sessionId) &
          t.chunkIndex.equals(chunkIndex) &
          t.language.equals(safeLang),
    );

    final fileId = '${sessionId}_${chunkIndex}_${safeLang.toLowerCase()}';
    GeneratedStudyPayload payload;

    if (cached != null) {
      final decoded = jsonDecode(cached.payloadJson) as Map<String, dynamic>;
      payload = GeneratedStudyPayload.fromJson(decoded);
    } else {
      payload = await AiEngine.generateStudyChunk(
        chunkText: chunk.rawText,
        language: safeLang,
        session: session,
      );
    }

    // 2. Synthesize (or load cached) neural TTS MP3 audio.
    final tts = await TtsEngine.synthesizeSpeech(
      text: payload.explanationNative,
      language: safeLang,
      fileId: fileId,
    );

    // 3. Persist clean AI results into PostgreSQL cache.
    if (cached == null && payload.warning == null) {
      await StudyChunkCache.db.insertRow(
        session,
        StudyChunkCache(
          sessionKey: sessionId,
          chunkIndex: chunkIndex,
          language: safeLang,
          payloadJson: jsonEncode(payload.toJson()),
          audioFilename: tts.filename,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    }

    final audioUrl = tts.filename != null ? '/api/audio/${tts.filename}' : null;
    final audioBase64 = tts.audioBytes != null
        ? base64Encode(tts.audioBytes!)
        : null;

    return StudyChunkResponse(
      chunkIndex: chunk.chunkIndex,
      density: chunk.density,
      wordCount: chunk.wordCount,
      chunkTitle: payload.chunkTitle,
      explanationNative: payload.explanationNative,
      keyTakeaways: payload.keyTakeaways,
      confidenceQuestion: payload.confidenceQuestion,
      examQuestion: payload.examQuestion,
      audioUrl: audioUrl,
      audioBase64: audioBase64,
      ttsEngine: tts.engine,
      warning: payload.warning,
    );
  }

  Future<UploadPdfResponse> _persistSession({
    required Session session,
    required String fileName,
    required List<ProcessedChunk> chunks,
  }) async {
    final sessionId = const Uuid().v4();

    await StudySession.db.insertRow(
      session,
      StudySession(
        sessionKey: sessionId,
        fileName: fileName,
        totalChunks: chunks.length,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final chunkRows = chunks
        .map(
          (c) => StudyChunk(
            sessionKey: sessionId,
            chunkIndex: c.chunkIndex,
            rawText: c.text,
            wordCount: c.wordCount,
            density: c.density,
          ),
        )
        .toList();

    await StudyChunk.db.insert(session, chunkRows);

    return UploadPdfResponse(
      sessionId: sessionId,
      fileName: fileName,
      totalChunks: chunks.length,
      chunksMeta: chunks
          .map(
            (c) => ChunkMeta(
              chunkIndex: c.chunkIndex,
              density: c.density,
              wordCount: c.wordCount,
            ),
          )
          .toList(),
    );
  }
}
