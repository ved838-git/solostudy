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

abstract class ChunkMeta
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChunkMeta._({
    required this.chunkIndex,
    required this.density,
    required this.wordCount,
  });

  factory ChunkMeta({
    required int chunkIndex,
    required String density,
    required int wordCount,
  }) = _ChunkMetaImpl;

  factory ChunkMeta.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChunkMeta(
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      density: jsonSerialization['density'] as String,
      wordCount: jsonSerialization['wordCount'] as int,
    );
  }

  int chunkIndex;

  String density;

  int wordCount;

  /// Returns a shallow copy of this [ChunkMeta]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChunkMeta copyWith({
    int? chunkIndex,
    String? density,
    int? wordCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChunkMeta',
      'chunkIndex': chunkIndex,
      'density': density,
      'wordCount': wordCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChunkMeta',
      'chunkIndex': chunkIndex,
      'density': density,
      'wordCount': wordCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ChunkMetaImpl extends ChunkMeta {
  _ChunkMetaImpl({
    required int chunkIndex,
    required String density,
    required int wordCount,
  }) : super._(
         chunkIndex: chunkIndex,
         density: density,
         wordCount: wordCount,
       );

  /// Returns a shallow copy of this [ChunkMeta]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChunkMeta copyWith({
    int? chunkIndex,
    String? density,
    int? wordCount,
  }) {
    return ChunkMeta(
      chunkIndex: chunkIndex ?? this.chunkIndex,
      density: density ?? this.density,
      wordCount: wordCount ?? this.wordCount,
    );
  }
}
