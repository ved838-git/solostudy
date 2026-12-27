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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ijyxetsf.ChunkMeta>,
          _isc.getType<_ibey2siy.ConfidenceQuestion>,
          _isc.getType<_ife3r477.ExamQuestion>,
          _isc.getType<_iuekc7q7.StudyChunk>,
          _isc.getType<_ixsgdbmu.StudyChunkCache>,
          _isc.getType<_iy16grt6.StudyChunkResponse>,
          _isc.getType<_iy5ogmgw.StudySession>,
          _isc.getType<_iehys93i.UploadPdfResponse>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ijyxetsf.ChunkMeta?>,
          _isc.getType<_ibey2siy.ConfidenceQuestion?>,
          _isc.getType<_ife3r477.ExamQuestion?>,
          _isc.getType<_iuekc7q7.StudyChunk?>,
          _isc.getType<_ixsgdbmu.StudyChunkCache?>,
          _isc.getType<_iy16grt6.StudyChunkResponse?>,
          _isc.getType<_iy5ogmgw.StudySession?>,
          _isc.getType<_iehys93i.UploadPdfResponse?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ijyxetsf.ChunkMeta>>,
          _isc.getType<Map<String, String>>,
        ],
        modules: const [],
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijyxetsf.ChunkMeta?>()) {
      return (data != null ? _ijyxetsf.ChunkMeta.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibey2siy.ConfidenceQuestion?>()) {
      return (data != null ? _ibey2siy.ConfidenceQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ife3r477.ExamQuestion?>()) {
      return (data != null ? _ife3r477.ExamQuestion.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuekc7q7.StudyChunk?>()) {
      return (data != null ? _iuekc7q7.StudyChunk.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixsgdbmu.StudyChunkCache?>()) {
      return (data != null ? _ixsgdbmu.StudyChunkCache.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy16grt6.StudyChunkResponse?>()) {
      return (data != null ? _iy16grt6.StudyChunkResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy5ogmgw.StudySession?>()) {
      return (data != null ? _iy5ogmgw.StudySession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iehys93i.UploadPdfResponse?>()) {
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
    return super.deserializeByClassName(data);
  }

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
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
