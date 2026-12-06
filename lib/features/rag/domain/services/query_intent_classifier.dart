import 'dart:math';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';

enum QueryIntent {
  conversational,
  knowledgeRetrieval,
}

/// Zero-shot / prototype-based query intent classifier that compares the query's
/// embedding against prototype anchor centroids in vector space.
class QueryIntentClassifier {
  final IEmbeddingService embeddingService;

  List<double>? _conversationalCentroid;
  List<double>? _retrievalCentroid;
  bool _isInitialized = false;

  static const List<String> _conversationalPrototypes = [
    'Hello, how are you?',
    'Hi there, good morning',
    'Good evening, hey',
    'Who are you and what do you do?',
    'What is your name? Tell me about yourself.',
    'Thank you very much, goodbye',
    'Nice to meet you, what can you do?',
    'How is your day going?',
  ];

  static const List<String> _retrievalPrototypes = [
    'What does the document say about this topic?',
    'Can you explain the details from the report?',
    'Where is this information mentioned in the documentation?',
    'According to the files, what are the requirements and guidelines?',
    'Give me data and specifications from the ingested documents.',
    'What are the key points in this section?',
    'What is the event, conference, congress, organization, or schedule?',
    'Explain the concept, architecture, framework, or guidelines.',
    'Tell me details about this subject or feature.',
  ];

  QueryIntentClassifier({
    required this.embeddingService,
  });

  /// Computes and caches prototype centroids for intent classification.
  Future<void> initialize() async {
    if (_isInitialized) return;

    if (!embeddingService.isReady) {
      await embeddingService.initialize();
    }

    _conversationalCentroid = await _computeCentroid(_conversationalPrototypes);
    _retrievalCentroid = await _computeCentroid(_retrievalPrototypes);
    _isInitialized = true;
  }

  /// Classifies the intent of a query using fast rule heuristics combined with
  /// cosine similarity to anchor centroids in vector space.
  Future<QueryIntent> classify(List<double> queryVector, {String? rawQuery}) async {
    // 1. Fast, unambiguous conversational heuristic (greetings / pleasantries)
    if (rawQuery != null) {
      if (_isConversationalPhrase(rawQuery)) {
        return QueryIntent.conversational;
      }
      // For any non-greeting query, allow knowledge retrieval so hybrid
      // keyword + vector search can check the knowledge base.
      return QueryIntent.knowledgeRetrieval;
    }

    if (!_isInitialized) {
      await initialize();
    }

    final convSim = _cosineSimilarity(queryVector, _conversationalCentroid!);
    final retSim = _cosineSimilarity(queryVector, _retrievalCentroid!);

    // If conversational similarity significantly exceeds retrieval similarity,
    // classify as conversational; otherwise prefer retrieval.
    if (convSim > retSim + 0.12) {
      return QueryIntent.conversational;
    }
    return QueryIntent.knowledgeRetrieval;
  }

  static bool _isConversationalPhrase(String query) {
    final q = query.trim().toLowerCase();
    final patterns = [
      RegExp(r'^(hi|hello|hey|howdy|hola|greetings)\b'),
      RegExp(r'^(good\s+(morning|afternoon|evening|day))\b'),
      RegExp(r'^(who\s+are\s+you|what\s+is\s+your\s+name|tell\s+me\s+about\s+yourself)\b'),
      RegExp(r'^(thank(s|\s+you)|bye|goodbye|see\s+you)\b'),
    ];
    return patterns.any((p) => p.hasMatch(q));
  }

  Future<List<double>> _computeCentroid(List<String> texts) async {
    final vectors = await Future.wait(
      texts.map((t) => embeddingService.embedQuery(t)),
    );

    final dim = vectors.first.length;
    final centroid = List<double>.filled(dim, 0.0);

    for (final vec in vectors) {
      for (int i = 0; i < dim; i++) {
        centroid[i] += vec[i];
      }
    }

    // L2 Normalize centroid
    double sumSquares = 0.0;
    for (int i = 0; i < dim; i++) {
      centroid[i] /= vectors.length;
      sumSquares += centroid[i] * centroid[i];
    }

    final norm = sqrt(max(sumSquares, 1e-12));
    return centroid.map((v) => v / norm).toList();
  }

  double _cosineSimilarity(List<double> a, List<double> b) {
    if (a.length != b.length) return 0.0;
    double dot = 0.0;
    double normA = 0.0;
    double normB = 0.0;
    for (int i = 0; i < a.length; i++) {
      dot += a[i] * b[i];
      normA += a[i] * a[i];
      normB += b[i] * b[i];
    }
    if (normA == 0.0 || normB == 0.0) return 0.0;
    return dot / (sqrt(normA) * sqrt(normB));
  }
}
