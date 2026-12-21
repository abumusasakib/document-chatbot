import 'package:common/common.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/core_2/data/repository/repository.dart';
import 'package:document_chatbot/features/rag/data/datasource/local/vector_local_datasource.dart';
import 'package:document_chatbot/features/rag/data/model/document_chunk_model.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_llm_generation_service.dart';
import 'package:document_chatbot/features/rag/data/mapper/document_chunk_mapper.dart';

@LazySingleton(as: RagRepository)
class RagRepositoryImpl extends Repository implements RagRepository {
  final VectorLocalDataSource vectorLocalDataSource;
  final DocumentChunkMapper mapper;
  final ILlmGenerationService llmGenerationService;

  RagRepositoryImpl({
    required this.vectorLocalDataSource,
    required this.mapper,
    required this.llmGenerationService,
  });

  @override
  Future<void> initialize() => vectorLocalDataSource.initialize();

  @override
  Future<void> insertChunks(List<DocumentChunkEntity> chunks) async {
    final models = chunks.map((c) => mapper.mapToModel(c)).toList();
    await vectorLocalDataSource.insertChunks(models);
  }

  @override
  Future<List<SearchResultEntity>> searchSimilar({
    required List<double> queryVector,
    String? queryText,
    int topK = 5,
    double minScore = 0.35,
  }) async {
    final rawResults = await vectorLocalDataSource.searchSimilar(
      queryVector: queryVector,
      queryText: queryText,
      topK: topK,
      minScore: minScore,
    );

    return rawResults.map((item) {
      final model = item['chunk'] as DocumentChunkModel;
      final score = item['score'] as double;
      return SearchResultEntity(
        chunk: mapper.mapToEntity(model),
        score: score,
      );
    }).toList();
  }

  @override
  Future<List<SearchResultEntity>> getCitationsByDocumentTitle(String title) async {
    final models = await vectorLocalDataSource.getChunksByDocumentTitle(title);
    return models.map((m) {
      return SearchResultEntity(
        chunk: mapper.mapToEntity(m),
        score: 1.0,
      );
    }).toList();
  }

  @override
  Future<List<DocumentChunkEntity>> getAllChunks() async {
    final result = await runThroughFailureCatcher<List<DocumentChunkEntity>>(
      () async {
        final models = await vectorLocalDataSource.getAllChunks();
        return Right(models.map(mapper.mapToEntity).toList());
      },
    );
    return result.getOrElse(() => const []);
  }

  @override
  Future<int> getChunkCount() async {
    final result = await runThroughFailureCatcher<int>(
      () async => Right(await vectorLocalDataSource.getChunkCount()),
    );
    return result.getOrElse(() => 0);
  }

  @override
  Future<void> clearAll() => vectorLocalDataSource.clearAll();

  @override
  Future<void> close() => vectorLocalDataSource.close();

  @override
  Future<Either<Failure, String>> generateAnswer(String prompt) {
    return runThroughFailureCatcher<String>(() async {
      final answer = await llmGenerationService.generate(prompt);
      return Right(answer);
    });
  }
}
