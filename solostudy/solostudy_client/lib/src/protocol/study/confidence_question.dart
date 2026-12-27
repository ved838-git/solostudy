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

abstract class ConfidenceQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConfidenceQuestion._({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.gentleHint,
  });

  factory ConfidenceQuestion({
    required String question,
    required List<String> options,
    required int correctIndex,
    required String gentleHint,
  }) = _ConfidenceQuestionImpl;

  factory ConfidenceQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConfidenceQuestion(
      question: jsonSerialization['question'] as String,
      options: _i9jhhma5.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      correctIndex: jsonSerialization['correctIndex'] as int,
      gentleHint: jsonSerialization['gentleHint'] as String,
    );
  }

  String question;

  List<String> options;

  int correctIndex;

  String gentleHint;

  /// Returns a shallow copy of this [ConfidenceQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConfidenceQuestion copyWith({
    String? question,
    List<String>? options,
    int? correctIndex,
    String? gentleHint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConfidenceQuestion',
      'question': question,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'gentleHint': gentleHint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConfidenceQuestion',
      'question': question,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'gentleHint': gentleHint,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConfidenceQuestionImpl extends ConfidenceQuestion {
  _ConfidenceQuestionImpl({
    required String question,
    required List<String> options,
    required int correctIndex,
    required String gentleHint,
  }) : super._(
         question: question,
         options: options,
         correctIndex: correctIndex,
         gentleHint: gentleHint,
       );

  /// Returns a shallow copy of this [ConfidenceQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConfidenceQuestion copyWith({
    String? question,
    List<String>? options,
    int? correctIndex,
    String? gentleHint,
  }) {
    return ConfidenceQuestion(
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
      correctIndex: correctIndex ?? this.correctIndex,
      gentleHint: gentleHint ?? this.gentleHint,
    );
  }
}
