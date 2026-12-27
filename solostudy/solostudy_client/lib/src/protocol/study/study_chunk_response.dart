/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:solostudy_client/src/protocol/protocol.dart' as _i9jhhma5;
import '../study/confidence_question.dart' as _iz97be9w;
import '../study/exam_question.dart' as _icdqnzaa;

abstract class StudyChunkResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudyChunkResponse._({
    required this.chunkIndex,
    required this.density,
    required this.wordCount,
    required this.chunkTitle,
    required this.explanationNative,
    required this.keyTakeaways,
    required this.confidenceQuestion,
    required this.examQuestion,
    this.audioUrl,
    this.audioBase64,
    required this.ttsEngine,
    this.warning,
  });

  factory StudyChunkResponse({
    required int chunkIndex,
    required String density,
    required int wordCount,
    required String chunkTitle,
    required String explanationNative,
    required List<String> keyTakeaways,
    required _iz97be9w.ConfidenceQuestion confidenceQuestion,
    required _icdqnzaa.ExamQuestion examQuestion,
    String? audioUrl,
    String? audioBase64,
    required String ttsEngine,
    String? warning,
  }) = _StudyChunkResponseImpl;

  factory StudyChunkResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyChunkResponse(
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      density: jsonSerialization['density'] as String,
      wordCount: jsonSerialization['wordCount'] as int,
      chunkTitle: jsonSerialization['chunkTitle'] as String,
      explanationNative: jsonSerialization['explanationNative'] as String,
      keyTakeaways: _i9jhhma5.Protocol().deserialize<List<String>>(
        jsonSerialization['keyTakeaways'],
      ),
      confidenceQuestion: _i9jhhma5.Protocol()
          .deserialize<_iz97be9w.ConfidenceQuestion>(
            jsonSerialization['confidenceQuestion'],
          ),
      examQuestion: _i9jhhma5.Protocol().deserialize<_icdqnzaa.ExamQuestion>(
        jsonSerialization['examQuestion'],
      ),
      audioUrl: jsonSerialization['audioUrl'] as String?,
      audioBase64: jsonSerialization['audioBase64'] as String?,
      ttsEngine: jsonSerialization['ttsEngine'] as String,
      warning: jsonSerialization['warning'] as String?,
    );
  }

  int chunkIndex;

  String density;

  int wordCount;

  String chunkTitle;

  String explanationNative;

  List<String> keyTakeaways;

  _iz97be9w.ConfidenceQuestion confidenceQuestion;

  _icdqnzaa.ExamQuestion examQuestion;

  String? audioUrl;

  String? audioBase64;

  String ttsEngine;

  String? warning;

  /// Returns a shallow copy of this [StudyChunkResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudyChunkResponse copyWith({
    int? chunkIndex,
    String? density,
    int? wordCount,
    String? chunkTitle,
    String? explanationNative,
    List<String>? keyTakeaways,
    _iz97be9w.ConfidenceQuestion? confidenceQuestion,
    _icdqnzaa.ExamQuestion? examQuestion,
    String? audioUrl,
    String? audioBase64,
    String? ttsEngine,
    String? warning,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyChunkResponse',
      'chunkIndex': chunkIndex,
      'density': density,
      'wordCount': wordCount,
      'chunkTitle': chunkTitle,
      'explanationNative': explanationNative,
      'keyTakeaways': keyTakeaways.toJson(),
      'confidenceQuestion': confidenceQuestion.toJson(),
      'examQuestion': examQuestion.toJson(),
      if (audioUrl != null) 'audioUrl': audioUrl,
      if (audioBase64 != null) 'audioBase64': audioBase64,
      'ttsEngine': ttsEngine,
      if (warning != null) 'warning': warning,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyChunkResponse',
      'chunkIndex': chunkIndex,
      'density': density,
      'wordCount': wordCount,
      'chunkTitle': chunkTitle,
      'explanationNative': explanationNative,
      'keyTakeaways': keyTakeaways.toJson(),
      'confidenceQuestion': confidenceQuestion.toJsonForProtocol(),
      'examQuestion': examQuestion.toJsonForProtocol(),
      if (audioUrl != null) 'audioUrl': audioUrl,
      if (audioBase64 != null) 'audioBase64': audioBase64,
      'ttsEngine': ttsEngine,
      if (warning != null) 'warning': warning,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyChunkResponseImpl extends StudyChunkResponse {
  _StudyChunkResponseImpl({
    required int chunkIndex,
    required String density,
    required int wordCount,
    required String chunkTitle,
    required String explanationNative,
    required List<String> keyTakeaways,
    required _iz97be9w.ConfidenceQuestion confidenceQuestion,
    required _icdqnzaa.ExamQuestion examQuestion,
    String? audioUrl,
    String? audioBase64,
    required String ttsEngine,
    String? warning,
  }) : super._(
         chunkIndex: chunkIndex,
         density: density,
         wordCount: wordCount,
         chunkTitle: chunkTitle,
         explanationNative: explanationNative,
         keyTakeaways: keyTakeaways,
         confidenceQuestion: confidenceQuestion,
         examQuestion: examQuestion,
         audioUrl: audioUrl,
         audioBase64: audioBase64,
         ttsEngine: ttsEngine,
         warning: warning,
       );

  /// Returns a shallow copy of this [StudyChunkResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudyChunkResponse copyWith({
    int? chunkIndex,
    String? density,
    int? wordCount,
    String? chunkTitle,
    String? explanationNative,
    List<String>? keyTakeaways,
    _iz97be9w.ConfidenceQuestion? confidenceQuestion,
    _icdqnzaa.ExamQuestion? examQuestion,
    Object? audioUrl = _Undefined,
    Object? audioBase64 = _Undefined,
    String? ttsEngine,
    Object? warning = _Undefined,
  }) {
    return StudyChunkResponse(
      chunkIndex: chunkIndex ?? this.chunkIndex,
      density: density ?? this.density,
      wordCount: wordCount ?? this.wordCount,
      chunkTitle: chunkTitle ?? this.chunkTitle,
      explanationNative: explanationNative ?? this.explanationNative,
      keyTakeaways: keyTakeaways ?? this.keyTakeaways.map((e0) => e0).toList(),
      confidenceQuestion:
          confidenceQuestion ?? this.confidenceQuestion.copyWith(),
      examQuestion: examQuestion ?? this.examQuestion.copyWith(),
      audioUrl: audioUrl is String? ? audioUrl : this.audioUrl,
      audioBase64: audioBase64 is String? ? audioBase64 : this.audioBase64,
      ttsEngine: ttsEngine ?? this.ttsEngine,
      warning: warning is String? ? warning : this.warning,
    );
  }
}
