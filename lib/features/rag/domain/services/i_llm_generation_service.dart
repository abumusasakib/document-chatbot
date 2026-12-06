/// Abstraction for text generation using on-device LLM (e.g. llama.cpp)
abstract class ILlmGenerationService {
  /// Generate a completion or response for a given prompt with optional system instruction.
  Future<String> generate(String prompt, {String? systemInstruction});

  /// Stream tokens progressively for real-time chat UI updates.
  Stream<String> generateStream(String prompt, {String? systemInstruction});

  /// Check whether the local model is initialized and ready to generate text.
  bool get isModelReady;
}
