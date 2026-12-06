import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/document_parser_service.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

@lazySingleton
class IngestDocumentUseCase {
  final IEmbeddingService embeddingService;
  final RagRepository ragRepository;
  final DocumentParserService documentParser;
  final AssetIndexLoaderService assetIndexLoader;

  IngestDocumentUseCase({
    required this.embeddingService,
    required this.ragRepository,
    required this.documentParser,
    AssetIndexLoaderService? assetIndexLoader,
  }) : assetIndexLoader = assetIndexLoader ?? AssetIndexLoaderService();

  Future<int> call(String filePath) async {
    List<DocumentChunkEntity> chunks = [];

    if (p.extension(filePath).toLowerCase() == '.json') {
      final file = File(filePath);
      if (await file.exists()) {
        final jsonStr = await file.readAsString();
        chunks = assetIndexLoader.parseIndexJsonString(jsonStr);
      }
    }

    if (chunks.isEmpty) {
      chunks = await documentParser.parseMarkdownFile(filePath);
    }
    if (chunks.isEmpty) return 0;

    final List<DocumentChunkEntity> embeddedChunks = [];
    for (final chunk in chunks) {
      final vector = await embeddingService.embedDocument(chunk.content);
      embeddedChunks.add(chunk.copyWith(embedding: vector));
    }

    await ragRepository.insertChunks(embeddedChunks);
    return embeddedChunks.length;
  }
}
