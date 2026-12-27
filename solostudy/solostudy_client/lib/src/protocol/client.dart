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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:solostudy_client/src/protocol/greetings/greeting.dart'
    as _ir0hmijn;
import 'package:solostudy_client/src/protocol/study/study_chunk_response.dart'
    as _i91qf2h1;
import 'package:solostudy_client/src/protocol/study/upload_pdf_response.dart'
    as _ieso33v6;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ir0hmijn.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ir0hmijn.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Main CalmStudy AI Serverpod endpoint (`client.study`).
/// Persists study sessions, density-scored chunks, and AI/TTS cache in PostgreSQL.
/// {@category Endpoint}
class EndpointStudy extends _isc.EndpointRef {
  EndpointStudy(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'study';

  /// Health probe for client and server diagnostics.
  _ida.Future<Map<String, String>> health() =>
      caller.callServerEndpoint<Map<String, String>>(
        'study',
        'health',
        {},
      );

  /// Uploads an English study PDF, extracts & chunks text (300-450 words),
  /// scores Concept Density (`low`, `medium`, `high`), and persists everything
  /// in PostgreSQL.
  _ida.Future<_ieso33v6.UploadPdfResponse> uploadPdf(
    String fileName,
    _idt.ByteData pdfBytes,
  ) => caller.callServerEndpoint<_ieso33v6.UploadPdfResponse>(
    'study',
    'uploadPdf',
    {
      'fileName': fileName,
      'pdfBytes': pdfBytes,
    },
  );

  /// Creates a study session directly from pasted English study text or a
  /// built-in sample lecture (useful for instant demos without a PDF file).
  _ida.Future<_ieso33v6.UploadPdfResponse> uploadStudyText(
    String title,
    String rawText,
  ) => caller.callServerEndpoint<_ieso33v6.UploadPdfResponse>(
    'study',
    'uploadStudyText',
    {
      'title': title,
      'rawText': rawText,
    },
  );

  /// Retrieves metadata for an existing study session by [sessionId].
  _ida.Future<_ieso33v6.UploadPdfResponse?> getSession(String sessionId) =>
      caller.callServerEndpoint<_ieso33v6.UploadPdfResponse?>(
        'study',
        'getSession',
        {'sessionId': sessionId},
      );

  /// Generates (or returns cached) analogy-first native-language explanation,
  /// adaptive confidence/exam Q&A, and neural TTS audio for a specific chunk.
  _ida.Future<_i91qf2h1.StudyChunkResponse> generateStudyChunk(
    String sessionId,
    int chunkIndex,
    String language,
  ) => caller.callServerEndpoint<_i91qf2h1.StudyChunkResponse>(
    'study',
    'generateStudyChunk',
    {
      'sessionId': sessionId,
      'chunkIndex': chunkIndex,
      'language': language,
    },
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointStudy study = EndpointStudy(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'study': study,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
