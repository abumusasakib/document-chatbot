import 'package:flutter_test/flutter_test.dart';
import 'package:document_chatbot/features/rag/data/services/embedding_gemma_service.dart';
import 'package:document_chatbot/features/rag/domain/services/query_intent_classifier.dart';

void main() {
  group('QueryIntentClassifier Tests', () {
    late EmbeddingGemmaService embeddingService;
    late QueryIntentClassifier classifier;

  setUp(() async {
      embeddingService = EmbeddingGemmaService(dimension: 64);
      await embeddingService.initialize();
      classifier = QueryIntentClassifier(embeddingService: embeddingService);
      await classifier.initialize();
    });

    test('Classifies conversational queries correctly', () async {
      final helloVec = await embeddingService.embedQuery('Hello, who are you?');
      final intent = await classifier.classify(helloVec);
      expect(intent, equals(QueryIntent.conversational));
    });

    test('Classifies document retrieval queries correctly', () async {
      final docVec = await embeddingService.embedQuery('What does the document say about the conference schedule?');
      final intent = await classifier.classify(docVec);
      expect(intent, equals(QueryIntent.knowledgeRetrieval));
    });
  });
}
