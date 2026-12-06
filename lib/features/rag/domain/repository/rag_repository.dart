import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';

abstract class RagRepository {
  Future<void> initialize();
  Future<void> insertChunks(List<DocumentChunkEntity> chunks);
  Future<List<SearchResultEntity>> searchSimilar({
    required List<double> queryVector,
    String? queryText,
    int topK = 5,
    double minScore = 0.35,
  });
  Future<List<SearchResultEntity>> getCitationsByDocumentTitle(String title);
  Future<List<DocumentChunkEntity>> getAllChunks();
  Future<int> getChunkCount();
  Future<void> clearAll();
  Future<void> close();
}
