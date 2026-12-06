import 'package:chatbot/chat.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_cubit/chatbot_response_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/speech_to_text_cubit/speech_to_text_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/render_widget_from_entity.dart';
import 'package:document_chatbot/features/common/presentation/widgets/appbar.dart';
import 'package:document_chatbot/features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart';
import 'package:document_chatbot/lang/localization_extension.dart';
import 'package:document_chatbot/core/network/connection_checker.dart';
import 'package:document_chatbot/core_2/presentation/failure_bloc.dart';
import 'package:document_chatbot/core_2/util/safe_context.dart';
import 'package:document_chatbot/src/resources/snackbar_service/snackbar_service.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/knowledge_asset_bottom_sheet.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen>
    with SafeContextMixin<ChatBotScreen>
    implements IUserInputListener {
  late ChatController chatController;
  late ChatBotResponseCubit chatBotResponseCubit;
  late ChatbotScreenCubit _chatbotScreenCubit;
  late SpeechToTextCubit _speechToTextCubit;
  bool isIgnoring = false;
  String translatedText = "";
  late RightLoaderEntity rightLoader = const RightLoaderEntity(
    isLoading: false,
  );
  late bool responseLoaded = true;
  String timeStamp = "";

  // Constants for cache calculation
  static const double _defaultItemHeight =
      300.0; // Average height of a chat item
  static const int _minimumCacheItems =
      20; // Number of items to cache by default

  // Cache extent will be calculated once during layout
  double _cacheExtent = _defaultItemHeight * _minimumCacheItems;

  @override
  void initState() {
    chatBotResponseCubit = BlocProvider.of<ChatBotResponseCubit>(context);
    _chatbotScreenCubit = BlocProvider.of<ChatbotScreenCubit>(context);
    _speechToTextCubit = BlocProvider.of<SpeechToTextCubit>(context);
    chatController = ChatController()..setUserInputListener(this);
    super.initState();
    _showKnowledgeBaseNotification();
  }

  @override
  void dispose() {
    super.dispose();
  }

  BlocListener _listenChatBotRequest() {
    return BlocListener<ChatBotResponseCubit, ChatBotResponseState>(
      listener: (context, state) async {
        _chatbotScreenCubit.addEntity(state);
        if (state is ChatBotResponseFailure) {
          Dependency.sl.get<GenericFailureBloc>().set(failure: state.failure);
        }
      },
    );
  }

  BlocListener _listenSpeechToTextRequest() {
    return BlocListener<SpeechToTextCubit, SpeechToTextState>(
      listener: (context, state) async {
        if (state is SpeechToTextLoading) {
          rightLoader = const RightLoaderEntity(isLoading: true);
          _chatbotScreenCubit.entityAddAndScroll(rightLoader);
        } else if (state is SpeechToTextSuccess) {
          rightLoader = const RightLoaderEntity(isLoading: false);
          _chatbotScreenCubit.removeEntity(rightLoader);
          translatedText = state.audioToText.text;
          timeStamp = state.audioToText.timeStamp;
          if (translatedText.isNotEmpty) {
            chatBotRequest(translatedText);
            responseLoaded = true;
          }
        } else if (state is SpeechToTextException) {
          rightLoader = const RightLoaderEntity(isLoading: false);
          _chatbotScreenCubit.removeEntity(rightLoader);
          Dependency.sl.get<GenericFailureBloc>().set(
            failure: Failure.unHandled(message: state.message),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, popResult) async {
        debugPrint('PopScope triggered: didPop=$didPop, result=$popResult');
        if (didPop) return;
        _chatbotScreenCubit.cancelChatBotRequest(ChatbotStringRes.ftCancel);
      },
      child: RootStack(
        snackbar: const SizedBox(),
        progressIndicator: ProgressIndicatorListenerWidget(
          child: const SizedBox.shrink(),
        ),
        enableDrawer: true,
        appBar: appBar(
          context,
          context.tr.chatbotName,
          context.tr.chatbotSubtitle,
          () {
            // await _chatbotScreenCubit
            //     .cancelChatBotRequest(ChatbotStringRes.ftCancel)
            //     .then((value) => Navigator.pop(context));

            _chatbotScreenCubit.cancelChatBotRequest(ChatbotStringRes.ftCancel);
            Navigator.pop(context);
          },
          isItBeforeLoggingIn: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.folder_special_outlined, size: 22),
              tooltip: 'Knowledge Base Assets',
              onPressed: () => KnowledgeAssetBottomSheet.show(context),
            ),
          ],
        ),
        firstChild: SafeArea(
          child: Container(
            color: ChatbotColor.backgroundColor,
            child: MultiBlocListener(
              listeners: [
                _listenChatBotRequest(),
                _listenSpeechToTextRequest(),
              ],
              child: ChatView(
                handleAudioRecordPermission: takeAudioRecordPermission,
                checkConnection: () => Dependency.sl
                    .get<ConnectionChecker>()
                    .isConnected(),
                swipeText: context.tr.swipeToCancel,
                messageTextFieldHintText:
                    context.tr.typeOrSpeakHere,
                chatController: chatController,
                recordBtnOverlayHintText:
                    context.tr.holdToRecord,
                itemsBuilder: (_) => BlocBuilder<ChatbotScreenCubit, ChatbotScreenState>(
                  builder: (context, state) {
                    return LayoutBuilder(
                      builder: (context, constraints) {
                        // Calculate cache extent based on available height
                        final itemsOnScreen =
                            (constraints.maxHeight / _defaultItemHeight).ceil();
                        _cacheExtent =
                            _defaultItemHeight *
                            (itemsOnScreen * 2 > _minimumCacheItems
                                ? itemsOnScreen * 2
                                : _minimumCacheItems);

                        debugPrint(
                          'Calculated cache extent for $itemsOnScreen items, cache extent: $_cacheExtent',
                        );

                        // Added cacheExtent calculation to render this screen during widget testing
                        // To revert the change, remove the cacheExtent calculation above along with the variables, remove wrapping with LayoutBuilder and set cacheExtent to double.infinity
                        // Note: Setting cacheExtent to double.infinity will fail to render this screen during widget testing

                        return Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                addAutomaticKeepAlives: true,
                                scrollCacheExtent: ScrollCacheExtent.pixels(
                                  _cacheExtent,
                                ),
                                controller: _chatbotScreenCubit.controller,
                                itemCount: state.listOfEntity.length,
                                itemBuilder: (_, index) {
                                  final entity = state.listOfEntity[index];
                                  debugPrint(
                                    'Rendering entity at index $index: $entity',
                                  );

                                  final isWelcomeChip =
                                      entity == ChatbotStringRes.kWelcomeChip;
                                  final isInteractive = isWelcomeChip || entity is GenericInfoEntity;

                                  index != state.listOfEntity.length - 1
                                      ? isIgnoring = true
                                      : isIgnoring = false;
                                  return IgnorePointer(
                                    ignoring: isInteractive
                                        ? false
                                        : isIgnoring,
                                    child: RenderWidgetFromEntity(
                                      entity: entity,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                loadingWidget: const SizedBox(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showKnowledgeBaseNotification() async {
    if (Dependency.sl.isRegistered<RagCoordinator>() &&
        Dependency.sl.isRegistered<SnackbarService>()) {
      final ragCoordinator = Dependency.sl.get<RagCoordinator>();
      await safeRunAsync((ctx) async {
        final count = await ctx.guard(
          ragCoordinator.ragRepository.getChunkCount(),
        );
        if (count > 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            safeRun((safeCtx) {
              Dependency.sl.get<SnackbarService>().showSnackbar(
                safeCtx,
                'Knowledge Base Active ($count indexed chunks in zvec)',
                backgroundColor: Colors.teal.shade700,
              );
            });
          });
        }
      });
    }
  }

  @override
  void onSetText(String text) {
    if (text.isNotEmpty) {
      chatBotRequest(text);
    }
  }

  @override
  void onSetVoice(String filePath) {
    log(filePath, name: 'chatbotscreen');
  }

  @override
  Future<void> getAudio(AudioEntity audioEntity) async {
    responseLoaded = false;
    await _speechToTextCubit.getText(audioEntity);
  }

  void chatBotRequest(String text) {
    log(text, name: 'chatBot keytext');
    _chatbotScreenCubit.addTextAndGetResponse(text, context);
  }

  @override
  void onError(IlisternerError ilisternerError) {
    log(ilisternerError.message, name: 'ilisternerError.message');
    _chatbotScreenCubit.onChatBotPackageErrorResponse(ilisternerError.message);
  }

  @override
  void onLoading(bool isLoading) {}

  Future<bool> takeAudioRecordPermission(BuildContext context) async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }
}
