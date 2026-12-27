/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'study/chunk_meta.dart' as _ijyxetsf;
import 'study/confidence_question.dart' as _ibey2siy;
import 'study/exam_question.dart' as _ife3r477;
import 'study/study_chunk.dart' as _iuekc7q7;
import 'study/study_chunk_cache.dart' as _ixsgdbmu;
import 'study/study_chunk_response.dart' as _iy16grt6;
import 'study/study_session.dart' as _iy5ogmgw;
import 'study/upload_pdf_response.dart' as _iehys93i;
export 'greetings/greeting.dart';
export 'study/chunk_meta.dart';
export 'study/confidence_question.dart';
export 'study/exam_question.dart';
export 'study/study_chunk.dart';
export 'study/study_chunk_cache.dart';
export 'study/study_chunk_response.dart';
export 'study/study_session.dart';
export 'study/upload_pdf_response.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ijyxetsf.ChunkMeta>,
          _is.getType<_ibey2siy.ConfidenceQuestion>,
          _is.getType<_ife3r477.ExamQuestion>,
          _is.getType<_iuekc7q7.StudyChunk>,
          _is.getType<_ixsgdbmu.StudyChunkCache>,
          _is.getType<_iy16grt6.StudyChunkResponse>,
          _is.getType<_iy5ogmgw.StudySession>,
          _is.getType<_iehys93i.UploadPdfResponse>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ijyxetsf.ChunkMeta?>,
          _is.getType<_ibey2siy.ConfidenceQuestion?>,
          _is.getType<_ife3r477.ExamQuestion?>,
          _is.getType<_iuekc7q7.StudyChunk?>,
          _is.getType<_ixsgdbmu.StudyChunkCache?>,
          _is.getType<_iy16grt6.StudyChunkResponse?>,
          _is.getType<_iy5ogmgw.StudySession?>,
          _is.getType<_iehys93i.UploadPdfResponse?>,
          _is.getType<List<String>>,
          _is.getType<List<_ijyxetsf.ChunkMeta>>,
          _is.getType<Map<String, String>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Greeting',
          'ChunkMeta',
          'ConfidenceQuestion',
          'ExamQuestion',
          'StudyChunk',
          'StudyChunkCache',
          'StudyChunkResponse',
          'StudySession',
          'UploadPdfResponse',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'study_chunk_caches',
      dartName: 'StudyChunkCache',
      schema: 'public',
      module: 'solostudy',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'chunkIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'audioFilename',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'study_chunk_cache_lookup_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'chunkIndex',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'language',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'study_chunks',
      dartName: 'StudyChunk',
      schema: 'public',
      module: 'solostudy',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'chunkIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'rawText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'wordCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'density',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'study_chunk_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'chunkIndex',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'study_sessions',
      dartName: 'StudySession',
      schema: 'public',
      module: 'solostudy',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalChunks',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'study_session_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ijyxetsf.ChunkMeta) {
      return _ijyxetsf.ChunkMeta.fromJson(data) as T;
    }
    if (t == _ibey2siy.ConfidenceQuestion) {
      return _ibey2siy.ConfidenceQuestion.fromJson(data) as T;
    }
    if (t == _ife3r477.ExamQuestion) {
      return _ife3r477.ExamQuestion.fromJson(data) as T;
    }
    if (t == _iuekc7q7.StudyChunk) {
      return _iuekc7q7.StudyChunk.fromJson(data) as T;
    }
    if (t == _ixsgdbmu.StudyChunkCache) {
      return _ixsgdbmu.StudyChunkCache.fromJson(data) as T;
    }
    if (t == _iy16grt6.StudyChunkResponse) {
      return _iy16grt6.StudyChunkResponse.fromJson(data) as T;
    }
    if (t == _iy5ogmgw.StudySession) {
      return _iy5ogmgw.StudySession.fromJson(data) as T;
    }
    if (t == _iehys93i.UploadPdfResponse) {
      return _iehys93i.UploadPdfResponse.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijyxetsf.ChunkMeta?>()) {
      return (data != null ? _ijyxetsf.ChunkMeta.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibey2siy.ConfidenceQuestion?>()) {
      return (data != null ? _ibey2siy.ConfidenceQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ife3r477.ExamQuestion?>()) {
      return (data != null ? _ife3r477.ExamQuestion.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuekc7q7.StudyChunk?>()) {
      return (data != null ? _iuekc7q7.StudyChunk.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixsgdbmu.StudyChunkCache?>()) {
      return (data != null ? _ixsgdbmu.StudyChunkCache.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iy16grt6.StudyChunkResponse?>()) {
      return (data != null ? _iy16grt6.StudyChunkResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iy5ogmgw.StudySession?>()) {
      return (data != null ? _iy5ogmgw.StudySession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iehys93i.UploadPdfResponse?>()) {
      return (data != null ? _iehys93i.UploadPdfResponse.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ijyxetsf.ChunkMeta>) {
      return (data as List)
              .map((e) => deserialize<_ijyxetsf.ChunkMeta>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ijyxetsf.ChunkMeta => 'ChunkMeta',
      _ibey2siy.ConfidenceQuestion => 'ConfidenceQuestion',
      _ife3r477.ExamQuestion => 'ExamQuestion',
      _iuekc7q7.StudyChunk => 'StudyChunk',
      _ixsgdbmu.StudyChunkCache => 'StudyChunkCache',
      _iy16grt6.StudyChunkResponse => 'StudyChunkResponse',
      _iy5ogmgw.StudySession => 'StudySession',
      _iehys93i.UploadPdfResponse => 'UploadPdfResponse',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('solostudy.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ijyxetsf.ChunkMeta():
        return 'ChunkMeta';
      case _ibey2siy.ConfidenceQuestion():
        return 'ConfidenceQuestion';
      case _ife3r477.ExamQuestion():
        return 'ExamQuestion';
      case _iuekc7q7.StudyChunk():
        return 'StudyChunk';
      case _ixsgdbmu.StudyChunkCache():
        return 'StudyChunkCache';
      case _iy16grt6.StudyChunkResponse():
        return 'StudyChunkResponse';
      case _iy5ogmgw.StudySession():
        return 'StudySession';
      case _iehys93i.UploadPdfResponse():
        return 'UploadPdfResponse';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ChunkMeta') {
      return deserialize<_ijyxetsf.ChunkMeta>(data['data']);
    }
    if (dataClassName == 'ConfidenceQuestion') {
      return deserialize<_ibey2siy.ConfidenceQuestion>(data['data']);
    }
    if (dataClassName == 'ExamQuestion') {
      return deserialize<_ife3r477.ExamQuestion>(data['data']);
    }
    if (dataClassName == 'StudyChunk') {
      return deserialize<_iuekc7q7.StudyChunk>(data['data']);
    }
    if (dataClassName == 'StudyChunkCache') {
      return deserialize<_ixsgdbmu.StudyChunkCache>(data['data']);
    }
    if (dataClassName == 'StudyChunkResponse') {
      return deserialize<_iy16grt6.StudyChunkResponse>(data['data']);
    }
    if (dataClassName == 'StudySession') {
      return deserialize<_iy5ogmgw.StudySession>(data['data']);
    }
    if (dataClassName == 'UploadPdfResponse') {
      return deserialize<_iehys93i.UploadPdfResponse>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iuekc7q7.StudyChunk:
        return _iuekc7q7.StudyChunk.t;
      case _ixsgdbmu.StudyChunkCache:
        return _ixsgdbmu.StudyChunkCache.t;
      case _iy5ogmgw.StudySession:
        return _iy5ogmgw.StudySession.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'solostudy';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
