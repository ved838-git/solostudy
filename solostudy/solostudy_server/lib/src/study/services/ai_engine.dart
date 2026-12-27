import 'dart:convert';
import 'dart:io';

import 'package:dotenv/dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Structured study explanation generated for a single PDF micro-chunk.
class GeneratedStudyPayload {
  final String chunkTitle;
  final String explanationNative;
  final List<String> keyTakeaways;
  final ConfidenceQuestion confidenceQuestion;
  final ExamQuestion examQuestion;
  final String? warning;

  const GeneratedStudyPayload({
    required this.chunkTitle,
    required this.explanationNative,
    required this.keyTakeaways,
    required this.confidenceQuestion,
    required this.examQuestion,
    this.warning,
  });

  Map<String, dynamic> toJson() => {
    'chunk_title': chunkTitle,
    'explanation_native': explanationNative,
    'key_takeaways': keyTakeaways,
    'confidence_question': {
      'question': confidenceQuestion.question,
      'options': confidenceQuestion.options,
      'correct_index': confidenceQuestion.correctIndex,
      'gentle_hint': confidenceQuestion.gentleHint,
    },
    'exam_question': {
      'question': examQuestion.question,
      'options': examQuestion.options,
      'correct_index': examQuestion.correctIndex,
      'simplified_reexplanation': examQuestion.simplifiedReexplanation,
    },
    if (warning != null) 'warning': warning,
  };

  factory GeneratedStudyPayload.fromJson(Map<String, dynamic> json) {
    final conf =
        (json['confidence_question'] as Map<String, dynamic>?) ?? const {};
    final exam = (json['exam_question'] as Map<String, dynamic>?) ?? const {};

    final confOptions = _stringList(
      conf['options'],
      fallback: const [
        'It simplifies the core concept step by step',
        'It skips the main principle completely',
        'It memorizes unrelated formulas',
        'None of the above',
      ],
    );
    final examOptions = _stringList(
      exam['options'],
      fallback: const [
        'Memorize without understanding',
        'Apply the core relationship from this concept',
        'Ignore the boundary conditions',
        'Replace all terms randomly',
      ],
    );

    final rawConfIdx = (conf['correct_index'] as num?)?.toInt() ?? 0;
    final rawExamIdx = (exam['correct_index'] as num?)?.toInt() ?? 1;

    return GeneratedStudyPayload(
      chunkTitle: (json['chunk_title']?.toString().trim().isNotEmpty ?? false)
          ? json['chunk_title'].toString().trim()
          : 'Core Concept',
      explanationNative:
          (json['explanation_native']?.toString().trim().isNotEmpty ?? false)
          ? json['explanation_native'].toString().trim()
          : 'Take a calm breath and read through this concept step by step.',
      keyTakeaways: _stringList(
        json['key_takeaways'],
        fallback: const [
          'Focus on the core idea first before memorizing details.',
          'Connect the terminology to an everyday example.',
          'Test your intuition with a quick practice check.',
        ],
      ).take(5).toList(),
      confidenceQuestion: ConfidenceQuestion(
        question:
            conf['question']?.toString().trim() ??
            'Which statement best captures the intuition of this section?',
        options: confOptions,
        correctIndex: rawConfIdx.clamp(0, confOptions.length - 1),
        gentleHint:
            conf['gentle_hint']?.toString().trim() ??
            'No worries at all! Re-read the analogy in the explanation and try again.',
      ),
      examQuestion: ExamQuestion(
        question:
            exam['question']?.toString().trim() ??
            'How would you apply this concept in an exam question?',
        options: examOptions,
        correctIndex: rawExamIdx.clamp(0, examOptions.length - 1),
        simplifiedReexplanation:
            exam['simplified_reexplanation']?.toString().trim() ??
            'Think of this concept like a simple cause-and-effect rule: understand what goes in and what comes out, and the exam step becomes straightforward.',
      ),
      warning: json['warning']?.toString(),
    );
  }

  static List<String> _stringList(
    dynamic value, {
    required List<String> fallback,
  }) {
    if (value is List) {
      final list = value
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
      if (list.isNotEmpty) return list;
    }
    return fallback;
  }
}

/// Calls Gemini 2.5 Flash to generate calm, analogy-first vernacular
/// explanations and confidence-ramping Q&A in strict JSON.
class AiEngine {
  static DotEnv? _cachedDotEnv;

  static const Set<String> supportedLanguages = {
    'Hindi',
    'English',
    'Bengali',
    'Tamil',
    'Telugu',
    'Marathi',
  };

  /// Resolves `GEMINI_API_KEY` from:
  /// 1. Serverpod passwords (`geminiApiKey` in `config/passwords.yaml` or Serverpod Cloud secret)
  /// 2. Process environment (`GEMINI_API_KEY`)
  /// 3. Local `.env` file (development convenience)
  static String? resolveApiKey(Session? session) {
    final fromPasswords = session?.passwords['geminiApiKey']?.trim();
    if (fromPasswords != null &&
        fromPasswords.isNotEmpty &&
        !fromPasswords.startsWith('your_')) {
      return fromPasswords;
    }

    final fromEnv = Platform.environment['GEMINI_API_KEY']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty && !fromEnv.startsWith('your_')) {
      return fromEnv;
    }

    _cachedDotEnv ??= DotEnv(includePlatformEnvironment: true, quiet: true)
      ..load(['.env', '../.env']);
    final fromDotEnv = _cachedDotEnv?['GEMINI_API_KEY']?.trim();
    if (fromDotEnv != null &&
        fromDotEnv.isNotEmpty &&
        !fromDotEnv.startsWith('your_')) {
      return fromDotEnv;
    }

    return null;
  }

  static const String defaultModel = 'gemini-3.5-flash-lite';

  static String resolveModel() {
    final fromEnv = Platform.environment['GEMINI_MODEL']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) return fromEnv;
    final fromDotEnv = _cachedDotEnv?['GEMINI_MODEL']?.trim();
    if (fromDotEnv != null && fromDotEnv.isNotEmpty) return fromDotEnv;
    return defaultModel;
  }

  /// Generates a calm, analogy-first vernacular study chunk + adaptive Q&A.
  static Future<GeneratedStudyPayload> generateStudyChunk({
    required String chunkText,
    required String language,
    Session? session,
  }) async {
    final safeLang = supportedLanguages.contains(language)
        ? language
        : 'English';
    final apiKey = resolveApiKey(session);

    if (apiKey == null) {
      return _buildFallbackPayload(
        chunkText: chunkText,
        language: safeLang,
        warning:
            'GEMINI_API_KEY is not configured yet. Showing offline study preview. '
            'Add GEMINI_API_KEY to solostudy_server/.env or Serverpod secrets '
            'to enable live Gemini vernacular explanations.',
      );
    }

    final model = resolveModel();
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/'
      '$model:generateContent?key=$apiKey',
    );

    final systemInstruction =
        'You are CalmStudy AI, a warm, calm, encouraging senior mentor helping '
        'an exam-stressed student understand dense English study material in '
        '$safeLang. Use simple everyday analogies and conversational, '
        'easy-to-listen phrasing—NEVER produce a robotic literal translation. '
        'Output strict JSON matching the exact schema requested.';

    final userPrompt = '''
Explain the following English study excerpt in $safeLang.

Rules:
- "chunk_title": Short, clear topic title in $safeLang (3-8 words).
- "explanation_native": Calm, analogy-first spoken explanation in $safeLang (120-180 words, natural for text-to-speech, no markdown bullets or raw symbols that sound awkward aloud).
- "key_takeaways": Exactly 3 concise, high-clarity bullet takeaways in $safeLang.
- "confidence_question": A gentle, low-stakes intuition check in $safeLang with exactly 4 options, "correct_index" (0-3), and a warm, encouraging "gentle_hint".
- "exam_question": A slightly deeper exam-style recall/application question in $safeLang with exactly 4 options, "correct_index" (0-3), and a "simplified_reexplanation" (2 simple analogy sentences if answered wrong).

Study Excerpt:
"""
$chunkText
"""
''';

    final requestBody = jsonEncode({
      'system_instruction': {
        'parts': [
          {'text': systemInstruction},
        ],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': userPrompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.4,
        'responseMimeType': 'application/json',
        'responseSchema': {
          'type': 'OBJECT',
          'properties': {
            'chunk_title': {'type': 'STRING'},
            'explanation_native': {'type': 'STRING'},
            'key_takeaways': {
              'type': 'ARRAY',
              'items': {'type': 'STRING'},
            },
            'confidence_question': {
              'type': 'OBJECT',
              'properties': {
                'question': {'type': 'STRING'},
                'options': {
                  'type': 'ARRAY',
                  'items': {'type': 'STRING'},
                },
                'correct_index': {'type': 'INTEGER'},
                'gentle_hint': {'type': 'STRING'},
              },
              'required': ['question', 'options', 'correct_index', 'gentle_hint'],
            },
            'exam_question': {
              'type': 'OBJECT',
              'properties': {
                'question': {'type': 'STRING'},
                'options': {
                  'type': 'ARRAY',
                  'items': {'type': 'STRING'},
                },
                'correct_index': {'type': 'INTEGER'},
                'simplified_reexplanation': {'type': 'STRING'},
              },
              'required': [
                'question',
                'options',
                'correct_index',
                'simplified_reexplanation',
              ],
            },
          },
          'required': [
            'chunk_title',
            'explanation_native',
            'key_takeaways',
            'confidence_question',
            'exam_question',
          ],
        },
      },
    });

    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: requestBody,
          )
          .timeout(const Duration(seconds: 45));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return _buildFallbackPayload(
          chunkText: chunkText,
          language: safeLang,
          warning:
              'Gemini API returned status ${response.statusCode}. Showing calm '
              'fallback summary so your study session stays uninterrupted.',
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        return _buildFallbackPayload(
          chunkText: chunkText,
          language: safeLang,
          warning: 'Gemini returned an empty response. Showing fallback summary.',
        );
      }

      final parts =
          ((candidates.first as Map<String, dynamic>)['content']
              as Map<String, dynamic>?)?['parts'] as List<dynamic>?;
      final rawJsonText = parts
          ?.map((p) => (p as Map<String, dynamic>)['text']?.toString() ?? '')
          .join('')
          .trim();

      if (rawJsonText == null || rawJsonText.isEmpty) {
        return _buildFallbackPayload(
          chunkText: chunkText,
          language: safeLang,
          warning: 'Gemini returned unreadable content. Showing fallback summary.',
        );
      }

      final cleanedJson = _stripCodeFences(rawJsonText);
      final parsed = jsonDecode(cleanedJson) as Map<String, dynamic>;
      return GeneratedStudyPayload.fromJson(parsed);
    } catch (e) {
      return _buildFallbackPayload(
        chunkText: chunkText,
        language: safeLang,
        warning:
            'Could not reach Gemini API ($e). Showing calm fallback summary.',
      );
    }
  }

  static String _stripCodeFences(String raw) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('```')) {
      return trimmed
          .replaceFirst(RegExp(r'^```(?:json)?\s*'), '')
          .replaceFirst(RegExp(r'\s*```$'), '')
          .trim();
    }
    return trimmed;
  }

  static GeneratedStudyPayload _buildFallbackPayload({
    required String chunkText,
    required String language,
    required String warning,
  }) {
    final sentences = chunkText
        .split(RegExp(r'(?<=[.!?])\s+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final preview = sentences.take(3).join(' ');
    final trimmedPreview = preview.length > 520
        ? '${preview.substring(0, 520)}...'
        : preview;

    final firstWords = chunkText
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(6)
        .join(' ');

    return GeneratedStudyPayload(
      chunkTitle: firstWords.isNotEmpty
          ? 'Study Concept: $firstWords'
          : 'Study Concept Preview ($language)',
      explanationNative:
          'Take a slow breath—here is the core idea of this section in simple '
          'terms. $trimmedPreview Focus on how each step connects to the next '
          'before worrying about memorizing exact phrasing.',
      keyTakeaways: [
        sentences.isNotEmpty
            ? _truncate(sentences.first, 120)
            : 'Identify the main principle introduced in this section.',
        sentences.length > 1
            ? _truncate(sentences[1], 120)
            : 'Notice how the supporting terms relate back to the main idea.',
        'Configure GEMINI_API_KEY for full analogy-first $language coaching.',
      ],
      confidenceQuestion: ConfidenceQuestion(
        question:
            'What is the calmest way to master this study chunk before exams?',
        options: const [
          'Understand the intuition and core relationship first',
          'Reread the entire textbook in one rushed sitting',
          'Skip practice checks completely',
          'Memorize symbols without knowing what they mean',
        ],
        correctIndex: 0,
        gentleHint:
            'You are doing great! Start with the intuition—once the "why" clicks, the details stick naturally.',
      ),
      examQuestion: ExamQuestion(
        question:
            'When an exam question tests this concept, what should you identify first?',
        options: const [
          'Only the page number it appeared on',
          'The core principle, given values, and how they connect',
          'Unrelated formulas from another chapter',
          'Guessing without reading the question stem',
        ],
        correctIndex: 1,
        simplifiedReexplanation:
            'Think of every exam question like a recipe: spot what ingredients (given values) you have and which rule connects them to the answer. Once you pair those two, the solution follows naturally.',
      ),
      warning: warning,
    );
  }

  static String _truncate(String s, int max) =>
      s.length <= max ? s : '${s.substring(0, max - 1)}…';
}
