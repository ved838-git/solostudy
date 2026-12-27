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
import '../study/chunk_meta.dart' as _i1yhn87z;

abstract class UploadPdfResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadPdfResponse._({
    required this.sessionId,
    required this.fileName,
    required this.totalChunks,
    required this.chunksMeta,
  });

  factory UploadPdfResponse({
    required String sessionId,
    required String fileName,
    required int totalChunks,
    required List<_i1yhn87z.ChunkMeta> chunksMeta,
  }) = _UploadPdfResponseImpl;

  factory UploadPdfResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadPdfResponse(
      sessionId: jsonSerialization['sessionId'] as String,
      fileName: jsonSerialization['fileName'] as String,
      totalChunks: jsonSerialization['totalChunks'] as int,
      chunksMeta: _i9jhhma5.Protocol().deserialize<List<_i1yhn87z.ChunkMeta>>(
        jsonSerialization['chunksMeta'],
      ),
    );
  }

  String sessionId;

  String fileName;

  int totalChunks;

  List<_i1yhn87z.ChunkMeta> chunksMeta;

  /// Returns a shallow copy of this [UploadPdfResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadPdfResponse copyWith({
    String? sessionId,
    String? fileName,
    int? totalChunks,
    List<_i1yhn87z.ChunkMeta>? chunksMeta,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadPdfResponse',
      'sessionId': sessionId,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'chunksMeta': chunksMeta.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadPdfResponse',
      'sessionId': sessionId,
      'fileName': fileName,
      'totalChunks': totalChunks,
      'chunksMeta': chunksMeta.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadPdfResponseImpl extends UploadPdfResponse {
  _UploadPdfResponseImpl({
    required String sessionId,
    required String fileName,
    required int totalChunks,
    required List<_i1yhn87z.ChunkMeta> chunksMeta,
  }) : super._(
         sessionId: sessionId,
         fileName: fileName,
         totalChunks: totalChunks,
         chunksMeta: chunksMeta,
       );

  /// Returns a shallow copy of this [UploadPdfResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadPdfResponse copyWith({
    String? sessionId,
    String? fileName,
    int? totalChunks,
    List<_i1yhn87z.ChunkMeta>? chunksMeta,
  }) {
    return UploadPdfResponse(
      sessionId: sessionId ?? this.sessionId,
      fileName: fileName ?? this.fileName,
      totalChunks: totalChunks ?? this.totalChunks,
      chunksMeta:
          chunksMeta ?? this.chunksMeta.map((e0) => e0.copyWith()).toList(),
    );
  }
}
