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

abstract class StudySession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudySession._({
    this.id,
    required this.sessionKey,
    required this.fileName,
    required this.totalChunks,
    required this.createdAt,
  });

  factory StudySession({
    int? id,
    required String sessionKey,
    required String fileName,
    required int totalChunks,
    required DateTime createdAt,
  }) = _StudySessionImpl;

  factory StudySession.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudySession(
      id: jsonSerialization['id'] as int?,
      sessionKey: jsonSerialization['sessionKey'] as String,
      fileName: jsonSerialization['fileName'] as String,
      totalChunks: jsonSerialization['totalChunks'] as int,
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

  String fileName;

  int totalChunks;

  DateTime createdAt;

  /// Returns a shallow copy of this [StudySession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudySession copyWith({
    int? id,
    String? sessionKey,
    String? fileName,
    int? totalChunks,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudySession',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudySession',
      if (id != null) 'id': id,
      'sessionKey': sessionKey,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudySessionImpl extends StudySession {
  _StudySessionImpl({
    int? id,
    required String sessionKey,
    required String fileName,
    required int totalChunks,
    required DateTime createdAt,
  }) : super._(
         id: id,
         sessionKey: sessionKey,
         fileName: fileName,
         totalChunks: totalChunks,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudySession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudySession copyWith({
    Object? id = _Undefined,
    String? sessionKey,
    String? fileName,
    int? totalChunks,
    DateTime? createdAt,
  }) {
    return StudySession(
      id: id is int? ? id : this.id,
      sessionKey: sessionKey ?? this.sessionKey,
      fileName: fileName ?? this.fileName,
      totalChunks: totalChunks ?? this.totalChunks,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
