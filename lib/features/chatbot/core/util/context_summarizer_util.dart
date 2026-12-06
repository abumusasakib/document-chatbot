import 'dart:developer';

/// Utilities for summarizing text and managing context length to prevent
/// token overflow and ggml_abort crashes in on-device llama models.
///
/// Follows the extractive summarization and text-chunking mechanisms from
/// summarizer-mobile.
class ContextSummarizerUtil {
  /// Maximum direct character limit for prompt text before context reduction is required.
  /// With contextSize=2048, batchSize=2048, system overhead ~100 tokens,
  /// 3500 chars (approx. 875-1000 tokens) provides a safe margin for context + generation.
  static const int defaultMaxDirectChars = 3500;

  /// Chunk size for long text chunking.
  static const int defaultChunkSize = 2500;
  static const int defaultChunkOverlap = 150;

  /// Standard English stop words for extractive frequency ranking.
  static const Set<String> _stopWords = {
    'the', 'a', 'an', 'and', 'or', 'but', 'is', 'are', 'was', 'were',
    'to', 'of', 'in', 'that', 'it', 'for', 'on', 'with', 'as', 'at',
    'by', 'from', 'this', 'which', 'be', 'has', 'have', 'had',
  };

  /// Extractive summarization using word frequency ranking (TF-IDF inspired).
  ///
  /// Extracts the most salient sentences while preserving original order,
  /// keeping the total character length within [maxChars].
  static String extractiveSummarize(
    String text, {
    int maxChars = defaultMaxDirectChars,
  }) {
    if (text.length <= maxChars) {
      return text;
    }

    // Split text into sentences using regex lookbehind
    final sentences = text.split(RegExp(r'(?<=[.!?])\s+'));
    if (sentences.length <= 3) {
      // Very few sentences, truncate cleanly at word boundary
      return truncateCleanly(text, maxChars);
    }

    // 1. Calculate word frequencies across the document
    final wordFrequencies = <String, int>{};
    for (final sentence in sentences) {
      final words = sentence.toLowerCase().split(RegExp(r'[^a-zA-Z0-9]'));
      for (final word in words) {
        if (word.length > 2 && !_stopWords.contains(word)) {
          wordFrequencies[word] = (wordFrequencies[word] ?? 0) + 1;
        }
      }
    }

    // 2. Score sentences based on normalized word frequencies
    final scoredSentences = <MapEntry<String, double>>[];
    for (final sentence in sentences) {
      final words = sentence.toLowerCase().split(RegExp(r'[^a-zA-Z0-9]'));
      double score = 0;
      int wordCount = 0;
      for (final word in words) {
        if (wordFrequencies.containsKey(word)) {
          score += wordFrequencies[word]!;
          wordCount++;
        }
      }
      final normalizedScore = wordCount > 0 ? score / wordCount : 0.0;
      scoredSentences.add(MapEntry(sentence, normalizedScore));
    }

    // 3. Rank sentences by score descending
    final ranked = List<MapEntry<String, double>>.from(scoredSentences)
      ..sort((a, b) => b.value.compareTo(a.value));

    // 4. Select top sentences until character budget is reached
    final selectedSentences = <String>{};
    int currentLength = 0;

    for (final entry in ranked) {
      final sentenceLen = entry.key.length + 1;
      if (currentLength + sentenceLen <= maxChars || selectedSentences.isEmpty) {
        selectedSentences.add(entry.key);
        currentLength += sentenceLen;
      }
    }

    // 5. Re-assemble sentences preserving original document order
    final summarized = sentences
        .where((s) => selectedSentences.contains(s))
        .join(' ');

    log(
      'Summarized context from ${text.length} chars down to ${summarized.length} chars '
      '(${sentences.length} sentences -> ${selectedSentences.length} sentences)',
    );

    return summarized.isNotEmpty ? summarized : truncateCleanly(text, maxChars);
  }

  /// Truncates [text] to [maxChars] cleanly at a sentence or word boundary.
  static String truncateCleanly(String text, int maxChars) {
    if (text.length <= maxChars) return text;
    int end = text.lastIndexOf(RegExp(r'[.\n]'), maxChars);
    if (end == -1 || end < maxChars ~/ 2) {
      end = text.lastIndexOf(' ', maxChars);
    }
    if (end == -1 || end < maxChars ~/ 2) {
      end = maxChars;
    }
    return '${text.substring(0, end).trim()}...';
  }

  /// Splits [text] into overlapping chunks for map-reduce or segmented processing.
  static List<String> chunkText(
    String text, {
    int maxChunkSize = defaultChunkSize,
    int overlap = defaultChunkOverlap,
  }) {
    final List<String> chunks = [];
    int start = 0;
    while (start < text.length) {
      int end = start + maxChunkSize;
      if (end >= text.length) {
        chunks.add(text.substring(start));
        break;
      }

      int splitPoint = text.lastIndexOf(RegExp(r'[.\n]'), end);
      if (splitPoint == -1 || splitPoint < start + (maxChunkSize ~/ 2)) {
        splitPoint = text.lastIndexOf(' ', end);
      }
      if (splitPoint == -1 || splitPoint < start + (maxChunkSize ~/ 2)) {
        splitPoint = end;
      }
      chunks.add(text.substring(start, splitPoint + 1));
      start = splitPoint + 1 - overlap;
      if (start < 0) start = splitPoint + 1;
    }
    return chunks;
  }
}
