import 'package:document_chatbot/features/chatbot/core/util/context_summarizer_util.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';
import 'package:document_chatbot/features/rag/domain/repository/rag_repository.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';
import 'package:document_chatbot/features/rag/domain/services/i_llm_generation_service.dart';
import 'package:document_chatbot/features/rag/domain/services/query_intent_classifier.dart';

class AnswerRagQueryUseCase {
  final IEmbeddingService embeddingService;
  final RagRepository ragRepository;
  final ILlmGenerationService llmGenerationService;
  final QueryIntentClassifier? intentClassifier;

  /// Default baseline minimum similarity score to retrieve vector candidates
  static const double kDefaultMinScore = 0.15;

  /// Semantic relevance threshold:
  /// The top citation's similarity score must be at least this value to indicate
  /// genuine semantic overlap with the ingested documents. Below this floor,
  /// retrieved chunks are discarded as out-of-domain noise or general conversation.
  static const double kRelevanceThreshold = 0.20;

  final double defaultMinScore;
  final double relevanceThreshold;

  AnswerRagQueryUseCase({
    required this.embeddingService,
    required this.ragRepository,
    required this.llmGenerationService,
    this.intentClassifier,
    this.defaultMinScore = kDefaultMinScore,
    this.relevanceThreshold = kRelevanceThreshold,
  });

  Future<RagResponseEntity> call(
    String query, {
    double? minScore,
    int topK = 4,
  }) async {
    final trimmedQuery = query.trim();

    // 1. Compute embedding vector for the query
    final queryVector = await embeddingService.embedQuery(trimmedQuery);

    // 2. Classify intent via prototype anchor centroids (Zero-shot / prototype-based)
    QueryIntent? detectedIntent;
    if (intentClassifier != null) {
      detectedIntent = await intentClassifier!.classify(queryVector, rawQuery: trimmedQuery);
    }

    // 3. Search vector database for candidates
    List<SearchResultEntity> citations = const [];
    if (detectedIntent != QueryIntent.conversational) {
      final rawResults = await ragRepository.searchSimilar(
        queryVector: queryVector,
        queryText: trimmedQuery,
        topK: topK,
        minScore: minScore ?? defaultMinScore,
      );

      // 4. Relevance Confidence Thresholding:
      // If minScore was explicitly overridden (e.g. In unit tests), respect it;
      // otherwise, check if top candidate satisfies the relevance threshold.
      final effectiveThreshold = minScore ?? relevanceThreshold;
      if (rawResults.isNotEmpty && rawResults.first.score >= effectiveThreshold) {
        // Keep candidates that meet the relevance floor, sorted highest score first
        citations = rawResults
            .where((r) => r.score >= (effectiveThreshold - 0.08))
            .toList()
          ..sort((a, b) => b.score.compareTo(a.score));
      }
    }

    // 5. Formulate prompt with self-attribution instructions for the LLM
    final prompt = _buildModelPrompt(trimmedQuery, citations);

    // 6. Delegate answer generation to the LLM model. Errors (e.g. a prompt
    // that overflowed the model's context/batch size) are caught and logged
    // at the repository level (see RagRepositoryImpl.generateAnswer /
    // Repository.catcher) rather than here, so this failure mode isn't
    // silently indistinguishable from a normal "model not ready" fallback.
    String answer;
    if (llmGenerationService.isModelReady) {
      final generationResult = await ragRepository.generateAnswer(prompt);
      answer = generationResult.fold(
        (_) => _fallbackSynthesizeAnswer(trimmedQuery, citations),
        (generated) => generated,
      );
    } else {
      // Model not yet loaded or initialized: synthesize directly
      answer = _fallbackSynthesizeAnswer(trimmedQuery, citations);
    }

    // 7. Strip any bracketed references text from the response answer,
    // as citations are displayed interactively via CitationBottomSheet in the UI.
    var cleanAnswer = answer
        .replaceAll(RegExp(r'<\|im_start\|>[^\n]*\n?'), '')
        .replaceAll(RegExp(r'<\|im_end\|>'), '')
        .replaceAll(RegExp(r'<\|[^|]+\|>'), '')
        // Some models leak a special-token tag with its opening `<|` dropped
        // (e.g. "mediate_feedback|> CloudCamp is..." or "_r:100|> Neuro is..."
        // instead of "<|mediate_feedback|> ..."), which the pattern above
        // never matches since it requires a leading `<|`. Strip a leading
        // bare tag-like fragment (word chars, digits, `:`/`.`/`-`) before
        // `|>` too.
        .replaceFirst(RegExp(r'^[\w:.\-]{1,40}\|>\s*'), '')
        .replaceAll(RegExp(r'\n*\[References:[^\]]*\]', caseSensitive: false), '')
        .trim()
        // Leftover stray special-token punctuation from a partially-matched
        // tag (e.g. a lone "|" before the real answer starts) — strip any
        // leading run of `< | >` and whitespace that precedes the first
        // real letter/digit of the answer.
        .replaceFirst(RegExp(r'^[<|>\s]+(?=[A-Za-z0-9])'), '');

    // Guard against malformed LLM template/tool-call artifacts (e.g. `|>{"template":...`)
    // or a degenerate generation that was almost entirely special-token noise,
    // leaving only stray punctuation (e.g. a lone ">") once stripped above —
    // either renders as a blank/garbage bubble, so fall back to a grounded
    // synthesis instead of showing it.
    if (cleanAnswer.startsWith('|>') ||
        cleanAnswer.startsWith('{"template"') ||
        !RegExp(r'[A-Za-z0-9]').hasMatch(cleanAnswer)) {
      cleanAnswer = _fallbackSynthesizeAnswer(trimmedQuery, citations)
          .replaceAll(RegExp(r'\n*\[References:[^\]]*\]', caseSensitive: false), '')
          .trim();
    }

    final isDocumentGrounded = citations.isNotEmpty &&
        detectedIntent != QueryIntent.conversational;

    return RagResponseEntity(
      answer: cleanAnswer,
      citations: isDocumentGrounded ? citations : const [],
    );
  }

  /// Constructs a context-grounded prompt for the LLM model.
  String _buildModelPrompt(String query, List<SearchResultEntity> citations) {
    if (citations.isEmpty) {
      // General or conversational question: let the model answer naturally
      return 'You are an On-Device Document Assistant chatbot. '
          'Respond helpfully, politely, and concisely to the following user message. '
          'Do not cite or fabricate references.\n\n'
          'User: $query\n'
          'Assistant:';
    }

    // Contextual RAG question: provide retrieved context to the model.
    //
    // The GGUF model runs with contextSize/batchSize both 2048 (see
    // chatbot_local_datasource.dart), and llm_llamacpp decodes the entire
    // formatted prompt in a single batch — if the prompt's token count
    // exceeds that ceiling, llama_decode fails outright ("Failed to
    // evaluate prompt"), which silently falls back to _fallbackSynthesizeAnswer
    // below instead of a real generated response. Citation chunks can run
    // ~300-400 tokens each; up to 4 of them plus instructions and the chat
    // template's own overhead can exceed 2048 tokens, so this budget must
    // stay well under ContextSummarizerUtil's own documented safe margin
    // (3500 chars / ~900 tokens) to leave headroom for everything else.
    const maxContextChars = 2400;
    final contextBuffer = StringBuffer();
    for (int i = 0; i < citations.length; i++) {
      final chunk = citations[i].chunk;
      final content = chunk.content.length > 900
          ? ContextSummarizerUtil.extractiveSummarize(chunk.content, maxChars: 700)
          : chunk.content;

      contextBuffer.writeln(
        '--- [${i + 1}] Context Document [${chunk.documentTitle} | ${chunk.sectionHeader}] ---\n'
        '$content\n',
      );
    }

    var aggregatedContext = contextBuffer.toString();
    if (aggregatedContext.length > maxContextChars) {
      aggregatedContext = ContextSummarizerUtil.extractiveSummarize(
        aggregatedContext,
        maxChars: maxContextChars,
      );
    }

    return 'You are an On-Device Document Assistant chatbot.\n'
        'Instructions:\n'
        '1. If the provided context documents contain relevant facts to answer the user question, '
        'answer accurately and concisely based on them, citing the source number inline (e.g. [1], [2]) where relevant.\n'
        '2. If the user question is a general greeting or conversational exchange (e.g. "Who are you?", "Hello"), '
        'respond naturally as an assistant without mentioning context documents.\n'
        '3. If the context does not contain enough information, state that clearly without guessing.\n\n'
        '$aggregatedContext\n'
        'User Question: $query\n'
        'Answer:';
  }

  /// Synthesis fallback when the LLM GGUF model binary is unready.
  String _fallbackSynthesizeAnswer(String query, List<SearchResultEntity> citations) {
    if (citations.isEmpty) {
      return "I couldn't find any relevant information in the ingested documents to answer your question. "
          "Please ask a question related to the loaded knowledge base documents.";
    }

    final top = citations.first.chunk;
    return 'Based on **${top.documentTitle}** (Section: *${top.sectionHeader}*):\n\n'
        '${top.content}';
  }
}
