/// A generic, feature-agnostic chunk of text with section metadata.
class TextChunk {
  final String sectionHeader;
  final String content;
  final int chunkIndex;
  final int tokenEstimate;

  const TextChunk({
    required this.sectionHeader,
    required this.content,
    required this.chunkIndex,
    required this.tokenEstimate,
  });
}

/// Reusable utility for splitting raw text or markdown into overlapping chunks.
class TextChunker {
  const TextChunker._();

  /// Splits [content] into overlapping [TextChunk]s, tracking Markdown `#` headers.
  static List<TextChunk> chunkText(
    String content, {
    int maxChunkChars = 1200,
    int overlapChars = 150,
  }) {
    if (content.trim().isEmpty) return [];

    final lines = content.split('\n');
    final List<TextChunk> chunks = [];
    String currentHeader = 'Overview';
    final StringBuffer currentBuffer = StringBuffer();
    int chunkIndex = 0;

    void flushChunk() {
      final text = currentBuffer.toString().trim();
      if (text.isNotEmpty) {
        chunks.add(TextChunk(
          sectionHeader: currentHeader,
          content: text,
          chunkIndex: chunkIndex++,
          tokenEstimate: (text.length / 4).round(),
        ));
      }
      currentBuffer.clear();
    }

    for (final line in lines) {
      final trimmed = line.trim();
      // Check for Markdown headers
      if (trimmed.startsWith('#')) {
        if (currentBuffer.length >= 300) {
          flushChunk();
        }
        currentHeader = trimmed.replaceAll(RegExp(r'^#+\s*'), '');
      }

      currentBuffer.writeln(line);

      // Chunk size reached
      if (currentBuffer.length >= maxChunkChars) {
        final text = currentBuffer.toString();
        // Extract overlap for continuity
        final overlap = text.length > overlapChars
            ? text.substring(text.length - overlapChars)
            : '';
        flushChunk();
        if (overlap.isNotEmpty) {
          currentBuffer.write(overlap);
        }
      }
    }

    flushChunk();
    return chunks;
  }
}
