import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:document_chatbot/features/rag/data/datasource/local/vector_local_datasource_impl.dart';
import 'package:document_chatbot/features/rag/data/repository_implementation/rag_repository_impl.dart';
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/document_parser_service.dart';
import 'package:document_chatbot/features/rag/data/services/embedding_gemma_service.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/local/chatbot_local_datasource.dart';
import 'package:document_chatbot/features/rag/data/services/llamacpp_generation_service.dart';
import 'package:document_chatbot/features/rag/domain/usecase/answer_rag_query_usecase.dart';
import 'package:document_chatbot/features/rag/domain/usecase/ingest_asset_index_usecase.dart';
import 'package:document_chatbot/features/rag/domain/usecase/ingest_document_usecase.dart';
import 'package:document_chatbot/features/rag/data/mapper/document_chunk_mapper.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  // path_provider has no native platform binding in a plain `flutter test`
  // run (no real iOS/Android/desktop host), so getApplicationDocumentsDirectory
  // throws MissingPluginException unless the channel is mocked. Respond with
  // a scratch temp directory so VectorLocalDataSourceImpl.initialize() can
  // actually exercise its real zvec-open-or-create path during tests instead
  // of always hitting the exception branch first.
  const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
  final tempDir = Directory.systemTemp.createTempSync('document_chatbot_test_');
  binding.defaultBinaryMessenger.setMockMethodCallHandler(
    pathProviderChannel,
    (call) async {
      switch (call.method) {
        case 'getApplicationDocumentsDirectory':
        case 'getApplicationSupportDirectory':
          return tempDir.path;
        default:
          return null;
      }
    },
  );

  tearDownAll(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(pathProviderChannel, null);
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  test('Asset Index Loader parses Python index.json structure', () {
    final loader = AssetIndexLoaderService();
    final jsonFile = File('assets/knowledge/index_shared_context.json');
    expect(jsonFile.existsSync(), isTrue);

    final jsonContent = jsonFile.readAsStringSync();
    final chunks = loader.parseIndexJsonString(jsonContent);

    expect(chunks.isNotEmpty, isTrue);
    expect(chunks.first.documentTitle.isNotEmpty, isTrue);
    expect(chunks.first.content.isNotEmpty, isTrue);
  });

  test('RAG Clean Architecture end-to-end question answering pipeline', () async {
    final embeddingService = EmbeddingGemmaService(dimension: 64);
    final localDataSource = VectorLocalDataSourceImpl(dimension: 64, enableNativeZvec: false);
    final mapper = DocumentChunkMapperImpl();
    final parser = DocumentParserService();
    final loader = AssetIndexLoaderService();

    final mockLlmService = LlamaCppGenerationService(
      chatBotLocalDataSource: ChatBotLocalDataSourceImpl(),
    );
    final ragRepository = RagRepositoryImpl(
      vectorLocalDataSource: localDataSource,
      mapper: mapper,
      llmGenerationService: mockLlmService,
    );
    final answerUc = AnswerRagQueryUseCase(
      embeddingService: embeddingService,
      ragRepository: ragRepository,
      llmGenerationService: mockLlmService,
    );
    final ingestAssetUc = IngestAssetIndexUseCase(embeddingService: embeddingService, ragRepository: ragRepository, assetIndexLoader: loader);
    final ingestDocUc = IngestDocumentUseCase(embeddingService: embeddingService, ragRepository: ragRepository, documentParser: parser);

    final coordinator = RagCoordinator(
      embeddingService: embeddingService,
      ragRepository: ragRepository,
      documentParser: parser,
      assetIndexLoader: loader,
      answerRagQueryUseCase: answerUc,
      ingestAssetIndexUseCase: ingestAssetUc,
      ingestDocumentUseCase: ingestDocUc,
    );

    await coordinator.initialize();

    final jsonFile = File('assets/knowledge/index_shared_context.json');
    final jsonContent = jsonFile.readAsStringSync();
    final chunks = loader.parseIndexJsonString(jsonContent).take(10).toList();

    final embeddedChunks = [];
    for (final c in chunks) {
      final vec = await embeddingService.embedDocument(c.content);
      embeddedChunks.add(c.copyWith(embedding: vec));
    }

    await ragRepository.insertChunks(embeddedChunks.cast());

    final response = await coordinator.answerQuestion(
      'What is in the shared context?',
      minScore: 0.10, // Test fixture uses mock pseudo-random embeddings
    );
    expect(response.answer.isNotEmpty, isTrue);
    expect(response.citations.isNotEmpty, isTrue);
  });
}
