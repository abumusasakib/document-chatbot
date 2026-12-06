import 'dart:async';
import 'dart:developer';
import 'dart:ffi';
import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:llm_llamacpp/llm_llamacpp.dart';
import 'package:document_chatbot/core/exception/exceptions.dart';
import 'package:document_chatbot/features/chatbot/core/util/context_summarizer_util.dart';

abstract class ChatBotLocalDataSource {
  bool get isInitialized;
  Future<void> initializeModel(String modelPath);
  Stream<String> generateResponseStream(String prompt);
  Future<String> generateResponse(String prompt);
}

@LazySingleton(as: ChatBotLocalDataSource)
class ChatBotLocalDataSourceImpl implements ChatBotLocalDataSource {
  LlamaCppChatRepository? _chatRepository;
  String? _modelPath;
  bool _isInitialized = false;

  @override
  bool get isInitialized => _isInitialized;

  @override
  Future<void> initializeModel(String modelPath) async {
    if (_isInitialized) return;

    try {
      final modelFile = File(modelPath);
      if (!await modelFile.exists()) {
        throw LocalModelNotInitializedException("Local model file not found at $modelPath");
      }

      _modelPath = modelPath;

      // Pre-load libraries in dependency order on Android to resolve dynamic linker errors
      if (Platform.isAndroid) {
        try {
          log("Pre-loading shared libraries to process namespace...");
          DynamicLibrary.open('libggml-base.so');
          DynamicLibrary.open('libggml.so');
          DynamicLibrary.open('libomp.so');
          DynamicLibrary.open('libllama.so');
          log("Shared libraries pre-loaded successfully.");
        } catch (e) {
          log("Warning: Pre-loading libraries manually encountered an issue: $e");
        }
      }

      // Initialize the repository with FFI bindings using the withModelPath constructor.
      // n_batch MUST be at least as large as the formatted prompt token count,
      // because llm_llamacpp decodes prompt tokens in a single batch (llama_decode).
      _chatRepository = LlamaCppChatRepository.withModelPath(
        _modelPath!,
        contextSize: 2048,
        batchSize: 2048,
        threads: 4,
      );

      _isInitialized = true;
      log("Local LLM model initialized successfully.");
    } catch (e) {
      log("Error initializing local model: $e");
      rethrow;
    }
  }

  @override
  Stream<String> generateResponseStream(String prompt) {
    if (!_isInitialized || _chatRepository == null) {
      return Stream.error(LocalModelNotInitializedException());
    }

    final systemInstruction =
        "You are a highly constrained, local information assistant. "
        "Keep answers brief, polite, and concise.";

    // Guard against prompt context overflow (e.g. huge pasted inputs)
    final safePrompt = prompt.length > ContextSummarizerUtil.defaultMaxDirectChars
        ? ContextSummarizerUtil.extractiveSummarize(
            prompt,
            maxChars: ContextSummarizerUtil.defaultMaxDirectChars,
          )
        : prompt;

    // Use a unique session ID per conversation turn or query to avoid native
    // llama context token accumulation across turns causing ggml_abort.
    final sessionId = 'chatbot_${DateTime.now().millisecondsSinceEpoch}';

    // Call the local C++ model and stream the response
    return _chatRepository!
        .streamChat(
          sessionId,
          messages: [
            LLMMessage(role: LLMRole.system, content: systemInstruction),
            LLMMessage(role: LLMRole.user, content: safePrompt),
          ],
        )
        .map((chunk) => chunk.message?.content ?? '')
        .handleError((Object error, StackTrace stackTrace) {
          log("Error in local LLM response stream: $error", error: error, stackTrace: stackTrace);
          throw LocalModelExecutionException("Local LLM model failed to generate response: $error");
        });
  }

  @override
  Future<String> generateResponse(String prompt) async {
    try {
      final stream = generateResponseStream(prompt);
      final buffer = StringBuffer();
      await for (final token in stream) {
        buffer.write(token);
      }
      return buffer.toString();
    } catch (e) {
      log("Error generating local response: $e");
      rethrow;
    }
  }
}
