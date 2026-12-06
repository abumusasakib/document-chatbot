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

    // 6. Delegate answer generation to the LLM model
    String answer;
    if (llmGenerationService.isModelReady) {
      try {
        answer = await llmGenerationService.generate(prompt);
      } catch (_) {
        // Fallback to grounded synthesis if LLM generation encounters an error
        answer = _fallbackSynthesizeAnswer(trimmedQuery, citations);
      }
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
        .replaceAll(RegExp(r'\n*\[References:[^\]]*\]', caseSensitive: false), '')
        .trim();

    // Guard against malformed LLM template/tool-call artifacts (e.g. `|>{"template":...`)
    if (cleanAnswer.startsWith('|>') || cleanAnswer.startsWith('{"template"')) {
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

    // Contextual RAG question: provide retrieved context to the model
    const maxContextChars = 4000;
    final contextBuffer = StringBuffer();
    for (int i = 0; i < citations.length; i++) {
      final chunk = citations[i].chunk;
      final content = chunk.content.length > 1200
          ? ContextSummarizerUtil.extractiveSummarize(chunk.content, maxChars: 1000)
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
        '${top.content.length > 350 ? "${top.content.substring(0, 350)}..." : top.content}';
  }
}
