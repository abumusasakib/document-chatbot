/// Abstract interface for on-device embedding models (EmbeddingGemma)
abstract class IEmbeddingService {
  /// Dimension of the vector output (e.g. 256, 512, or 768 for EmbeddingGemma)
  int get dimension;

  /// Whether the on-device model weights are loaded and ready
  bool get isReady;

  /// Initialize model runtime and allocate tensors
  Future<void> initialize();

  /// Generate embedding vector for a document chunk
  /// Formats with standard prefix: `search_document: [content]`
  Future<List<double>> embedDocument(String text);

  /// Generate embedding vector for a user query
  /// Formats with standard prefix: `search_query: [query]`
  Future<List<double>> embedQuery(String query);

  /// Batch embedding generation
  Future<List<List<double>>> embedBatch(List<String> texts, {bool isQuery = false});

  /// Dispose runtime resources
  Future<void> dispose();
}
