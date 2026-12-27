import 'dart:convert';
import 'dart:typed_data';

import 'package:solostudy_server/src/study/services/pdf_processor.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  group('PdfProcessor unit tests', () {
    test('chunks long study text into 300-450 word micro-sprints', () {
      final sentence =
          'Thermodynamics explains how thermal energy moves between systems and converts into mechanical work during equilibrium processes. ';
      final longText = List.filled(45, sentence).join();

      final chunks = PdfProcessor.chunkAndScoreText(longText);
      expect(chunks.length, greaterThanOrEqualTo(2));
      for (var i = 0; i < chunks.length - 1; i++) {
        expect(chunks[i].wordCount, greaterThanOrEqualTo(250));
        expect(chunks[i].wordCount, lessThanOrEqualTo(490));
      }
    });

    test('classifies high, medium, and low concept density accurately', () {
      const highDensityText =
          'For electromagnetic wave propagation, E = mc^2 + 1/2 * k * x^2 - 9.81 * 100% + ∑(i=1..10) ∫ f(x) dx = 42.5 where thermodynamics, electromagnetism, superconductivity, and quantummechanics interact continuously.';
      const lowDensityText =
          'A calm walk in the morning helps your brain rest and makes hard ideas feel easy when you sit down to read your notes with a clear mind.';

      final highScore = PdfProcessor.calculateDensityScore(highDensityText);
      final lowScore = PdfProcessor.calculateDensityScore(lowDensityText);

      expect(PdfProcessor.classifyDensity(highScore), equals('high'));
      expect(PdfProcessor.classifyDensity(lowScore), equals('low'));
    });

    test('extracts text from a valid minimal PDF offline', () {
      const pdfSource =
          '%PDF-1.4\n'
          '1 0 obj << /Length 85 >> stream\n'
          'BT /F1 12 Tf 72 720 Td (Newton second law states F = m * a for every moving body.) Tj ET\n'
          'endstream endobj\n'
          '%%EOF\n';
      final bytes = Uint8List.fromList(latin1.encode(pdfSource));
      final extracted = PdfProcessor.extractTextPureDart(bytes);

      expect(extracted, contains('Newton second law'));
      expect(extracted, contains('F = m * a'));
    });
  });

  withServerpod('StudyEndpoint integration tests', (sessionBuilder, endpoints) {
    test('health returns ok', () async {
      final result = await endpoints.study.health(sessionBuilder);
      expect(result['status'], equals('ok'));
      expect(result['service'], equals('CalmStudy AI'));
    });

    test('uploadPdf persists session & chunks and generates study chunk', () async {
      const pdfSource =
          '%PDF-1.4\n'
          '1 0 obj << /Length 220 >> stream\n'
          'BT /F1 12 Tf 72 720 Td '
          '(Photosynthesis converts sunlight, water, and carbon dioxide into glucose and oxygen inside plant chloroplasts. '
          'The light-dependent reactions capture solar energy as ATP and NADPH molecules.) Tj ET\n'
          'endstream endobj\n'
          '%%EOF\n';
      final bytes = Uint8List.fromList(latin1.encode(pdfSource));
      final byteData = ByteData.sublistView(bytes);

      final uploaded = await endpoints.study.uploadPdf(
        sessionBuilder,
        'biology_notes.pdf',
        byteData,
      );

      expect(uploaded.sessionId, isNotEmpty);
      expect(uploaded.fileName, equals('biology_notes.pdf'));
      expect(uploaded.totalChunks, greaterThanOrEqualTo(1));
      expect(uploaded.chunksMeta.first.chunkIndex, equals(0));

      final fetched = await endpoints.study.getSession(
        sessionBuilder,
        uploaded.sessionId,
      );
      expect(fetched, isNotNull);
      expect(fetched!.totalChunks, equals(uploaded.totalChunks));

      final chunkResp = await endpoints.study.generateStudyChunk(
        sessionBuilder,
        uploaded.sessionId,
        0,
        'Hindi',
      );
      expect(chunkResp.chunkIndex, equals(0));
      expect(chunkResp.chunkTitle, isNotEmpty);
      expect(chunkResp.explanationNative, isNotEmpty);
      expect(chunkResp.keyTakeaways, isNotEmpty);
      expect(chunkResp.confidenceQuestion.options.length, equals(4));
      expect(chunkResp.examQuestion.options.length, equals(4));
    });
  });
}
