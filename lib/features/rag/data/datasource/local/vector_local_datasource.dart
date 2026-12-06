import 'package:document_chatbot/features/rag/data/model/document_chunk_model.dart';

abstract class VectorLocalDataSource {
  Future<void> initialize();
  Future<void> insertChunks(List<DocumentChunkModel> chunks);
  Future<List<Map<String, dynamic>>> searchSimilar({
    required List<double> queryVector,
    String? queryText,
    int topK = 5,
    double minScore = 0.35,
  });
  Future<List<DocumentChunkModel>> getChunksByDocumentTitle(String title);
  Future<List<DocumentChunkModel>> getAllChunks();
  Future<int> getChunkCount();
  Future<void> clearAll();
  Future<void> close();
}
