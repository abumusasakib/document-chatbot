import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:document_chatbot/core/di/injection.dart';
import 'package:document_chatbot/src/blocs/shared_bloc.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_cubit/chatbot_response_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/speech_to_text_cubit/speech_to_text_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_screen_cubit/chatbot_screen_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/screens/chatbot_screen.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart';

import 'package:document_chatbot/core_2/presentation/generic_failure_handler.dart';
import 'package:document_chatbot/l10n/app_localizations.dart';
import 'package:document_chatbot/l10n/old_app_localizations.dart';

import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Configure all dependencies via Injectable
  await configureDependencies(environment: Environment.prod);

  final ragCoordinator = Dependency.sl.get<RagCoordinator>();
  await ragCoordinator.initialize();

  // Auto-ingest pre-computed JSON knowledge base assets on startup
  final assetLoader = Dependency.sl.get<AssetIndexLoaderService>();
  final catalog = await assetLoader.loadCatalog();
  for (final item in catalog) {
    await ragCoordinator.ingestAssetIndex(item.assetPath);
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProgressIndicatorListenerCubit>(
          create: (context) => Dependency.sl.get<ProgressIndicatorListenerCubit>(),
        ),
        BlocProvider<ChatBotResponseCubit>(
          create: (context) => Dependency.sl.get<ChatBotResponseCubit>(),
        ),
        BlocProvider<ChatbotScreenCubit>(
          create: (context) => ChatbotScreenCubit(
            context.read<ChatBotResponseCubit>(),
            Dependency.sl.get(),
          ),
        ),
        BlocProvider<SpeechToTextCubit>(
          create: (context) => Dependency.sl.get<SpeechToTextCubit>(),
        ),
      ],
      child: MaterialApp(
        title: 'On-Device AI Document Chatbot',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          OldAppLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const GenericFailureHandler(child: ChatBotScreen()),
      ),
    );
  }
}
