// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:chatbot/domain/mapper/audio_mapper.dart' as _i741;
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/io_client.dart' as _i431;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/chatbot/core/di/chatbot_support_module.dart' as _i858;
import '../../features/chatbot/core/http.client/chatbot_download_api.dart'
    as _i1046;
import '../../features/chatbot/data/datasource/local/chatbot_local_datasource.dart'
    as _i485;
import '../../features/chatbot/data/datasource/local/local_speech_processor.dart'
    as _i901;
import '../../features/chatbot/data/datasource/remote/model_download_remote_datasource.dart'
    as _i648;
import '../../features/chatbot/data/mapper/audio_to_text_mapper.dart' as _i767;
import '../../features/chatbot/data/repository_implementation/audio_to_text_repository_impl.dart'
    as _i648;
import '../../features/chatbot/data/repository_implementation/document_rag_chatbot_repository_impl.dart'
    as _i822;
import '../../features/chatbot/domain/repository/audio_to_text_repository.dart'
    as _i1053;
import '../../features/chatbot/domain/repository/chatbot_repository.dart'
    as _i1027;
import '../../features/chatbot/domain/usecase/get_audio_to_text.dart' as _i622;
import '../../features/chatbot/domain/usecase/get_chatbot_response.dart'
    as _i921;
import '../../features/chatbot/presentation/bloc/chatbot_cubit/chatbot_response_cubit.dart'
    as _i46;
import '../../features/chatbot/presentation/bloc/speech_to_text_cubit/speech_to_text_cubit.dart'
    as _i361;
import '../../features/common/core/di/common_module.dart' as _i1069;
import '../../features/common/domain/repository/locale_repository.dart'
    as _i230;
import '../../features/common/domain/usecase/locale_usecase.dart' as _i1020;
import '../../features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart'
    as _i685;
import '../../features/pdf_extractor/data/services/pure_dart_pdf_text_extractor.dart'
    as _i340;
import '../../features/pdf_extractor/domain/services/i_pdf_text_extractor.dart'
    as _i650;
import '../../features/rag/core/di/rag_module.dart' as _i282;
import '../../features/rag/data/datasource/local/vector_local_datasource.dart'
    as _i927;
import '../../features/rag/data/mapper/document_chunk_mapper.dart' as _i455;
import '../../features/rag/data/repository_implementation/rag_repository_impl.dart'
    as _i211;
import '../../features/rag/data/services/asset_index_loader_service.dart'
    as _i351;
import '../../features/rag/data/services/document_parser_service.dart' as _i900;
import '../../features/rag/data/services/rag_coordinator.dart' as _i796;
import '../../features/rag/domain/repository/rag_repository.dart' as _i294;
import '../../features/rag/domain/services/i_embedding_service.dart' as _i754;
import '../../features/rag/domain/services/i_llm_generation_service.dart'
    as _i422;
import '../../features/rag/domain/services/query_intent_classifier.dart'
    as _i632;
import '../../features/rag/domain/usecase/answer_rag_query_usecase.dart'
    as _i353;
import '../../features/rag/domain/usecase/ingest_asset_index_usecase.dart'
    as _i539;
import '../../features/rag/domain/usecase/ingest_document_usecase.dart'
    as _i687;
import '../http_client/api_client.dart' as _i742;
import '../http_client/api_config.dart' as _i481;
import '../network/connection_checker.dart' as _i1050;
import 'network_module.dart' as _i567;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final commonModule = _$CommonModule();
    final networkModule = _$NetworkModule();
    final chatbotSupportModule = _$ChatbotSupportModule();
    final ragModule = _$RagModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => commonModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i895.Connectivity>(() => networkModule.connectivity);
    gh.lazySingleton<_i431.IOClient>(() => networkModule.ioClient);
    gh.lazySingleton<_i481.APIConfig>(() => networkModule.apiConfig);
    gh.lazySingleton<_i685.ProgressIndicatorListenerCubit>(
      () => networkModule.progressIndicatorListenerCubit,
    );
    gh.lazySingleton<_i741.AudioMapper>(() => chatbotSupportModule.audioMapper);
    gh.lazySingleton<_i767.AudioToTextMapper>(
      () => chatbotSupportModule.audioToTextMapper,
    );
    gh.lazySingleton<_i927.VectorLocalDataSource>(
      () => ragModule.vectorLocalDataSource,
    );
    gh.lazySingleton<_i754.IEmbeddingService>(() => ragModule.embeddingService);
    gh.lazySingleton<_i351.AssetIndexLoaderService>(
      () => _i351.AssetIndexLoaderService(),
    );
    gh.lazySingleton<_i230.LocaleRepository>(
      () => commonModule.localeRepository(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i1050.ConnectionChecker>(
      () => networkModule.connectionChecker(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i485.ChatBotLocalDataSource>(
      () => _i485.ChatBotLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i650.IPdfTextExtractor>(
      () => _i340.PureDartPdfTextExtractor(),
    );
    gh.lazySingleton<_i901.LocalSpeechProcessor>(
      () => _i901.LocalSpeechProcessorImpl(),
    );
    gh.lazySingleton<_i422.ILlmGenerationService>(
      () => ragModule.llmGenerationService(gh<_i485.ChatBotLocalDataSource>()),
    );
    gh.lazySingleton<_i1020.GetSavedLocaleUsecase>(
      () => commonModule.getSavedLocaleUsecase(gh<_i230.LocaleRepository>()),
    );
    gh.lazySingleton<_i1020.SaveLocaleUsecase>(
      () => commonModule.saveLocaleUsecase(gh<_i230.LocaleRepository>()),
    );
    gh.lazySingleton<_i455.DocumentChunkMapper>(
      () => _i455.DocumentChunkMapperImpl(),
    );
    gh.lazySingleton<_i742.ApiClient>(
      () =>
          networkModule.apiClient(gh<_i481.APIConfig>(), gh<_i431.IOClient>()),
    );
    gh.lazySingleton<_i632.QueryIntentClassifier>(
      () => ragModule.queryIntentClassifier(gh<_i754.IEmbeddingService>()),
    );
    gh.lazySingleton<_i1046.ChatBotDownloadApi>(
      () => _i1046.ChatBotDownloadApiImpl(gh<_i742.ApiClient>()),
    );
    gh.lazySingleton<_i900.DocumentParserService>(
      () => _i900.DocumentParserService(
        pdfTextExtractor: gh<_i650.IPdfTextExtractor>(),
      ),
    );
    gh.lazySingleton<_i294.RagRepository>(
      () => _i211.RagRepositoryImpl(
        vectorLocalDataSource: gh<_i927.VectorLocalDataSource>(),
        mapper: gh<_i455.DocumentChunkMapper>(),
        llmGenerationService: gh<_i422.ILlmGenerationService>(),
      ),
    );
    gh.lazySingleton<_i648.ModelDownloadRemoteDataSource>(
      () => _i648.ModelDownloadRemoteDataSourceImpl(
        downloadApi: gh<_i1046.ChatBotDownloadApi>(),
        progressCubit: gh<_i685.ProgressIndicatorListenerCubit>(),
      ),
    );
    gh.lazySingleton<_i1053.AudioToTextRepository>(
      () => _i648.AudioToTextRepositoryImpl(
        audioMappper: gh<_i741.AudioMapper>(),
        audioToTextMapper: gh<_i767.AudioToTextMapper>(),
        localSpeechProcessor: gh<_i901.LocalSpeechProcessor>(),
        modelDownloadRemoteDataSource:
            gh<_i648.ModelDownloadRemoteDataSource>(),
        apiConfig: gh<_i481.APIConfig>(),
      ),
    );
    gh.lazySingleton<_i539.IngestAssetIndexUseCase>(
      () => _i539.IngestAssetIndexUseCase(
        embeddingService: gh<_i754.IEmbeddingService>(),
        ragRepository: gh<_i294.RagRepository>(),
        assetIndexLoader: gh<_i351.AssetIndexLoaderService>(),
      ),
    );
    gh.lazySingleton<_i687.IngestDocumentUseCase>(
      () => _i687.IngestDocumentUseCase(
        embeddingService: gh<_i754.IEmbeddingService>(),
        ragRepository: gh<_i294.RagRepository>(),
        documentParser: gh<_i900.DocumentParserService>(),
        assetIndexLoader: gh<_i351.AssetIndexLoaderService>(),
      ),
    );
    gh.lazySingleton<_i353.AnswerRagQueryUseCase>(
      () => ragModule.answerRagQueryUseCase(
        gh<_i754.IEmbeddingService>(),
        gh<_i294.RagRepository>(),
        gh<_i422.ILlmGenerationService>(),
        gh<_i632.QueryIntentClassifier>(),
      ),
    );
    gh.lazySingleton<_i622.GetAudioToTextUC>(
      () => _i622.GetAudioToTextUC(
        audioToTextRepository: gh<_i1053.AudioToTextRepository>(),
      ),
    );
    gh.lazySingleton<_i796.RagCoordinator>(
      () => _i796.RagCoordinator(
        embeddingService: gh<_i754.IEmbeddingService>(),
        ragRepository: gh<_i294.RagRepository>(),
        documentParser: gh<_i900.DocumentParserService>(),
        assetIndexLoader: gh<_i351.AssetIndexLoaderService>(),
        answerRagQueryUseCase: gh<_i353.AnswerRagQueryUseCase>(),
        ingestAssetIndexUseCase: gh<_i539.IngestAssetIndexUseCase>(),
        ingestDocumentUseCase: gh<_i687.IngestDocumentUseCase>(),
      ),
    );
    gh.factory<_i361.SpeechToTextCubit>(
      () => _i361.SpeechToTextCubit(gh<_i622.GetAudioToTextUC>()),
    );
    gh.lazySingleton<_i1027.ChatBotRepository>(
      () => _i822.DocumentRagChatBotRepositoryImpl(
        chatBotLocalDataSource: gh<_i485.ChatBotLocalDataSource>(),
        modelDownloadRemoteDataSource:
            gh<_i648.ModelDownloadRemoteDataSource>(),
        apiConfig: gh<_i481.APIConfig>(),
        ragCoordinator: gh<_i796.RagCoordinator>(),
      ),
    );
    gh.lazySingleton<_i921.ChatBotResponseUc>(
      () => _i921.ChatBotResponseUc(gh<_i1027.ChatBotRepository>()),
    );
    gh.factory<_i46.ChatBotResponseCubit>(
      () => _i46.ChatBotResponseCubit(
        chatBotResponseUc: gh<_i921.ChatBotResponseUc>(),
      ),
    );
    return this;
  }
}

class _$CommonModule extends _i1069.CommonModule {}

class _$NetworkModule extends _i567.NetworkModule {}

class _$ChatbotSupportModule extends _i858.ChatbotSupportModule {}

class _$RagModule extends _i282.RagModule {}
