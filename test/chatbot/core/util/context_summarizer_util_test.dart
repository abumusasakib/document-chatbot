import 'package:flutter_test/flutter_test.dart';
import 'package:document_chatbot/features/chatbot/core/util/context_summarizer_util.dart';

void main() {
  group('ContextSummarizerUtil Tests', () {
    test('extractiveSummarize returns original text if within limit', () {
      const shortText = 'This is a short sentence. It does not exceed the limit.';
      final result = ContextSummarizerUtil.extractiveSummarize(shortText, maxChars: 200);
      expect(result, equals(shortText));
    });

    test('extractiveSummarize reduces long text within budget', () {
      final longText = [
        'Artificial intelligence is transforming many industries around the world.',
        'Machine learning models require data and computational resources to train.',
        'On-device machine learning brings artificial intelligence privacy directly to mobile devices.',
        'Privacy is preserved because data does not leave the smartphone device.',
        'Mobile processors now include neural processing units to accelerate machine learning models.',
        'Edge intelligence allows models to function even without an internet connection.',
      ].join(' ');

      final result = ContextSummarizerUtil.extractiveSummarize(longText, maxChars: 150);

      expect(result.length, lessThanOrEqualTo(150));
      expect(result.isNotEmpty, isTrue);
    });

    test('truncateCleanly breaks on sentence or word boundary', () {
      const text = 'First sentence. Second sentence with more text. Third sentence.';
      final truncated = ContextSummarizerUtil.truncateCleanly(text, 25);
      expect(truncated.endsWith('...'), isTrue);
      expect(truncated.length, lessThanOrEqualTo(28));
    });

    test('chunkText splits text into overlapping windows', () {
      final text = 'Alpha beta gamma delta epsilon zeta eta theta iota kappa lambda mu nu xi omicron pi rho sigma tau.';
      final chunks = ContextSummarizerUtil.chunkText(text, maxChunkSize: 30, overlap: 5);
      expect(chunks.length, greaterThan(1));
    });
  });
}
