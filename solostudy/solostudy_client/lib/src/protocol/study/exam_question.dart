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

abstract class ExamQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExamQuestion._({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.simplifiedReexplanation,
  });

  factory ExamQuestion({
    required String question,
    required List<String> options,
    required int correctIndex,
    required String simplifiedReexplanation,
  }) = _ExamQuestionImpl;

  factory ExamQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExamQuestion(
      question: jsonSerialization['question'] as String,
      options: _i9jhhma5.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      correctIndex: jsonSerialization['correctIndex'] as int,
      simplifiedReexplanation:
          jsonSerialization['simplifiedReexplanation'] as String,
    );
  }

  String question;

  List<String> options;

  int correctIndex;

  String simplifiedReexplanation;

  /// Returns a shallow copy of this [ExamQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExamQuestion copyWith({
    String? question,
    List<String>? options,
    int? correctIndex,
    String? simplifiedReexplanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExamQuestion',
      'question': question,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'simplifiedReexplanation': simplifiedReexplanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExamQuestion',
      'question': question,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      'simplifiedReexplanation': simplifiedReexplanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ExamQuestionImpl extends ExamQuestion {
  _ExamQuestionImpl({
    required String question,
    required List<String> options,
    required int correctIndex,
    required String simplifiedReexplanation,
  }) : super._(
         question: question,
         options: options,
         correctIndex: correctIndex,
         simplifiedReexplanation: simplifiedReexplanation,
       );

  /// Returns a shallow copy of this [ExamQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExamQuestion copyWith({
    String? question,
    List<String>? options,
    int? correctIndex,
    String? simplifiedReexplanation,
  }) {
    return ExamQuestion(
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
      correctIndex: correctIndex ?? this.correctIndex,
      simplifiedReexplanation:
          simplifiedReexplanation ?? this.simplifiedReexplanation,
    );
  }
}
