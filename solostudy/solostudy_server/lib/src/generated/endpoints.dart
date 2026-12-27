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
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../study/study_endpoint.dart' as _imoa97ic;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'study': _imoa97ic.StudyEndpoint()
        ..initialize(
          server,
          'study',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['study'] = _is.EndpointConnector(
      name: 'study',
      endpoint: endpoints['study']!,
      methodConnectors: {
        'health': _is.MethodConnector(
          name: 'health',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['study'] as _imoa97ic.StudyEndpoint).health(
                session,
              ),
        ),
        'uploadPdf': _is.MethodConnector(
          name: 'uploadPdf',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pdfBytes': _is.ParameterDescription(
              name: 'pdfBytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['study'] as _imoa97ic.StudyEndpoint).uploadPdf(
                    session,
                    params['fileName'],
                    params['pdfBytes'],
                  ),
        ),
        'uploadStudyText': _is.MethodConnector(
          name: 'uploadStudyText',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rawText': _is.ParameterDescription(
              name: 'rawText',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['study'] as _imoa97ic.StudyEndpoint)
                  .uploadStudyText(
                    session,
                    params['title'],
                    params['rawText'],
                  ),
        ),
        'getSession': _is.MethodConnector(
          name: 'getSession',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['study'] as _imoa97ic.StudyEndpoint).getSession(
                    session,
                    params['sessionId'],
                  ),
        ),
        'generateStudyChunk': _is.MethodConnector(
          name: 'generateStudyChunk',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'chunkIndex': _is.ParameterDescription(
              name: 'chunkIndex',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['study'] as _imoa97ic.StudyEndpoint)
                  .generateStudyChunk(
                    session,
                    params['sessionId'],
                    params['chunkIndex'],
                    params['language'],
                  ),
        ),
      },
    );
  }
}
