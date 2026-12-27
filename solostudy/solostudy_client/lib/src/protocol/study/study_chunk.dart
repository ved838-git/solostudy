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

abstract class StudyChunk
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudyChunk._({
    this.id,
    required this.sessionKey,
    required this.chunkIndex,
    required this.rawText,
    required this.wordCount,
    required this.density,
  });

  factory StudyChunk({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String rawText,
    required int wordCount,
    required String density,
  }) = _StudyChunkImpl;

  factory StudyChunk.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyChunk(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      rawText: jsonSerialization['rawText'] as String,
      wordCount: jsonSerialization['wordCount'] as int,
      density: jsonSerialization['density'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String sessionKey;

  int chunkIndex;

  String rawText;

  int wordCount;

  String density;

  /// Returns a shallow copy of this [StudyChunk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudyChunk copyWith({
    int? id,
    String? sessionKey,
    int? chunkIndex,
    String? rawText,
    int? wordCount,
    String? density,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyChunk',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'rawText': rawText,
      'wordCount': wordCount,
      'density': density,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyChunk',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'rawText': rawText,
      'wordCount': wordCount,
      'density': density,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyChunkImpl extends StudyChunk {
  _StudyChunkImpl({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String rawText,
    required int wordCount,
    required String density,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         chunkIndex: chunkIndex,
         rawText: rawText,
         wordCount: wordCount,
         density: density,
       );

  /// Returns a shallow copy of this [StudyChunk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudyChunk copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    int? chunkIndex,
    String? rawText,
    int? wordCount,
    String? density,
  }) {
    return StudyChunk(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      rawText: rawText ?? this.rawText,
      wordCount: wordCount ?? this.wordCount,
      density: density ?? this.density,
    );
  }
}
