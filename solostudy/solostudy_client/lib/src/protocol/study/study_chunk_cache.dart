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

abstract class StudyChunkCache
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudyChunkCache._({
    this.id,
    required this.sessionKey,
    required this.chunkIndex,
    required this.language,
    required this.payloadJson,
    this.audioFilename,
    required this.createdAt,
  });

  factory StudyChunkCache({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String language,
    required String payloadJson,
    String? audioFilename,
    required DateTime createdAt,
  }) = _StudyChunkCacheImpl;

  factory StudyChunkCache.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyChunkCache(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      language: jsonSerialization['language'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      audioFilename: jsonSerialization['audioFilename'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String sessionKey;

  int chunkIndex;

  String language;

  String payloadJson;

  String? audioFilename;

  DateTime createdAt;

  /// Returns a shallow copy of this [StudyChunkCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudyChunkCache copyWith({
    int? id,
    String? sessionKey,
    int? chunkIndex,
    String? language,
    String? payloadJson,
    String? audioFilename,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyChunkCache',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'language': language,
      'payloadJson': payloadJson,
      if (audioFilename != null) 'audioFilename': audioFilename,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyChunkCache',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'chunkIndex': chunkIndex,
      'language': language,
      'payloadJson': payloadJson,
      if (audioFilename != null) 'audioFilename': audioFilename,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyChunkCacheImpl extends StudyChunkCache {
  _StudyChunkCacheImpl({
    int? id,
    required String sessionKey,
    required int chunkIndex,
    required String language,
    required String payloadJson,
    String? audioFilename,
    required DateTime createdAt,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         chunkIndex: chunkIndex,
         language: language,
         payloadJson: payloadJson,
         audioFilename: audioFilename,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudyChunkCache]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudyChunkCache copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    int? chunkIndex,
    String? language,
    String? payloadJson,
    Object? audioFilename = _Undefined,
    DateTime? createdAt,
  }) {
    return StudyChunkCache(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      language: language ?? this.language,
      payloadJson: payloadJson ?? this.payloadJson,
      audioFilename: audioFilename is String?
          ? audioFilename
          : this.audioFilename,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
