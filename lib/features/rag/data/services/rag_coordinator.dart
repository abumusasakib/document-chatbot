import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/document_parser_service.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';
import 'package:document_chatbot/features/rag/domain/usecase/answer_rag_query_usecase.dart';
import 'package:document_chatbot/features/rag/domain/usecase/ingest_asset_index_usecase.dart';
import 'package:document_chatbot/features/rag/domain/usecase/ingest_document_usecase.dart';

@lazySingleton
class RagCoordinator {
  final IEmbeddingService embeddingService;
  final RagRepository ragRepository;
  final DocumentParserService documentParser;
  final AssetIndexLoaderService assetIndexLoader;
  final AnswerRagQueryUseCase answerRagQueryUseCase;
  final IngestAssetIndexUseCase ingestAssetIndexUseCase;
  final IngestDocumentUseCase ingestDocumentUseCase;

  RagCoordinator({
    required this.embeddingService,
    required this.ragRepository,
    required this.documentParser,
    required this.assetIndexLoader,
    required this.answerRagQueryUseCase,
    required this.ingestAssetIndexUseCase,
    required this.ingestDocumentUseCase,
  });

  Future<void> initialize() async {
    await embeddingService.initialize();
    await ragRepository.initialize();
  }

  Future<int> ingestAssetIndex(String assetPath, {bool isFile = false}) =>
      ingestAssetIndexUseCase(assetPath, isFile: isFile);

  Future<int> ingestDocument(String filePath) => ingestDocumentUseCase(filePath);

  List<SearchResultEntity> _lastCitations = const [];

  List<SearchResultEntity> get lastCitations => _lastCitations;

  Future<RagResponseEntity> answerQuestion(
    String query, {
    double? minScore,
    int topK = 4,
  }) async {
    final response = await answerRagQueryUseCase(
      query,
      minScore: minScore,
      topK: topK,
    );
    _lastCitations = response.citations;
    return response;
  }

  Future<List<SearchResultEntity>> getCitationsByDocumentTitle(String title) =>
      ragRepository.getCitationsByDocumentTitle(title);

  /// Exports all currently indexed chunks to a portable `index_*.json` file
  /// in the application documents directory and returns the saved file path.
  Future<String?> exportKnowledgeBase({String? indexName}) async {
    final chunks = await ragRepository.getAllChunks();
    if (chunks.isEmpty) return null;

    final name = indexName ?? 'knowledge_backup_${DateTime.now().millisecondsSinceEpoch}';
    final jsonStr = assetIndexLoader.buildIndexJsonString(chunks, indexName: name);
    final dir = await getApplicationDocumentsDirectory();
    final outFile = File(p.join(dir.path, 'index_$name.json'));
    await outFile.writeAsString(jsonStr);
    return outFile.path;
  }
}
