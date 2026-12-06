import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/core_2/util/text_chunker.dart';
import 'package:document_chatbot/features/pdf_extractor/data/services/pure_dart_pdf_text_extractor.dart';
import 'package:document_chatbot/features/pdf_extractor/domain/services/i_pdf_text_extractor.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

@lazySingleton
class DocumentParserService {
  final Uuid _uuid = const Uuid();
  final IPdfTextExtractor _pdfTextExtractor;

  DocumentParserService({IPdfTextExtractor? pdfTextExtractor})
      : _pdfTextExtractor = pdfTextExtractor ?? PureDartPdfTextExtractor();

  /// Parse a markdown file into structured DocumentChunkEntity units with section headers
  Future<List<DocumentChunkEntity>> parseMarkdownFile(
    String filePath, {
    int maxChunkChars = 1200,
    int overlapChars = 150,
  }) async {
    final file = File(filePath);
    if (!await file.exists()) {
      return [];
    }

    final ext = p.extension(filePath).toLowerCase();
    final String content;
    if (ext == '.pdf') {
      content = await _pdfTextExtractor.extractText(filePath);
    } else {
      content = await file.readAsString();
    }

    final fileName = p.basename(filePath);
    return parseText(
      content: content,
      sourcePath: filePath,
      documentTitle: fileName,
      maxChunkChars: maxChunkChars,
      overlapChars: overlapChars,
    );
  }

  /// Parses raw text or markdown content into overlapping [DocumentChunkEntity] items.
  List<DocumentChunkEntity> parseText({
    required String content,
    required String sourcePath,
    required String documentTitle,
    int maxChunkChars = 1200,
    int overlapChars = 150,
  }) {
    return TextChunker.chunkText(
      content,
      maxChunkChars: maxChunkChars,
      overlapChars: overlapChars,
    )
        .map(
          (chunk) => DocumentChunkEntity(
            id: _uuid.v4(),
            sourcePath: sourcePath,
            documentTitle: documentTitle,
            sectionHeader: chunk.sectionHeader,
            content: chunk.content,
            chunkIndex: chunk.chunkIndex,
            tokenEstimate: chunk.tokenEstimate,
          ),
        )
        .toList();
  }
}
