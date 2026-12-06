/// Contract for extracting plain text from PDF files.
abstract class IPdfTextExtractor {
  /// Extracts readable text from the PDF file at [filePath].
  Future<String> extractText(String filePath);
}
