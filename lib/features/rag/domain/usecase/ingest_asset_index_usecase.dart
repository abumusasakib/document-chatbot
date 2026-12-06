import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

@lazySingleton
class IngestAssetIndexUseCase {
  final IEmbeddingService embeddingService;
  final RagRepository ragRepository;
  final AssetIndexLoaderService assetIndexLoader;

  IngestAssetIndexUseCase({
    required this.embeddingService,
    required this.ragRepository,
    required this.assetIndexLoader,
  });

  Future<int> call(String assetPath, {bool isFile = false}) async {
    final List<DocumentChunkEntity> chunks;
    if (isFile) {
      final file = File(assetPath);
      if (!await file.exists()) return 0;
      chunks = assetIndexLoader.parseIndexJsonString(await file.readAsString());
    } else {
      chunks = await assetIndexLoader.loadChunksFromAsset(assetPath);
    }
    if (chunks.isEmpty) return 0;

    final List<DocumentChunkEntity> embeddedChunks = [];
    final batch = chunks.take(150).toList();
    for (final chunk in batch) {
      final vector = await embeddingService.embedDocument(chunk.content);
      embeddedChunks.add(chunk.copyWith(embedding: vector));
    }

    await ragRepository.insertChunks(embeddedChunks);
    return embeddedChunks.length;
  }
}
