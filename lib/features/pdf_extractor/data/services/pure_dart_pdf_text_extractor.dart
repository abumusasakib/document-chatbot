import 'dart:convert';
import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/pdf_extractor/domain/services/i_pdf_text_extractor.dart';

/// Pure-Dart PDF text extractor supporting uncompressed and FlateDecode streams.
@LazySingleton(as: IPdfTextExtractor)
class PureDartPdfTextExtractor implements IPdfTextExtractor {
  @override
  Future<String> extractText(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final raw = latin1.decode(bytes, allowInvalid: true);
    final buffer = StringBuffer();

    final streamRegex = RegExp(r'stream\r?\n(.*?)\r?\nendstream', dotAll: true);
    for (final match in streamRegex.allMatches(raw)) {
      final streamBody = match.group(1) ?? '';
      String decoded = streamBody;
      try {
        final decompressed = zlib.decode(latin1.encode(streamBody));
        decoded = latin1.decode(decompressed, allowInvalid: true);
      } catch (_) {
        // Not zlib-compressed; use raw stream text
      }
      _extractTextOperators(decoded, buffer);
    }

    if (buffer.isEmpty) {
      _extractTextOperators(raw, buffer);
    }
    return buffer.toString().trim();
  }

  void _extractTextOperators(String pdfStream, StringBuffer out) {
    final tjRegex = RegExp(r'\(([^()\\]*(?:\\.[^()\\]*)*)\)\s*Tj');
    for (final m in tjRegex.allMatches(pdfStream)) {
      final text = _unescapePdfString(m.group(1) ?? '');
      if (text.trim().isNotEmpty) out.writeln(text);
    }

    final tjArrayRegex = RegExp(r'\[(.*?)\]\s*TJ', dotAll: true);
    final innerStrRegex = RegExp(r'\(([^()\\]*(?:\\.[^()\\]*)*)\)');
    for (final arr in tjArrayRegex.allMatches(pdfStream)) {
      final line = StringBuffer();
      for (final s in innerStrRegex.allMatches(arr.group(1) ?? '')) {
        line.write(_unescapePdfString(s.group(1) ?? ''));
      }
      final text = line.toString().trim();
      if (text.isNotEmpty) out.writeln(text);
    }
  }

  String _unescapePdfString(String s) => s
      .replaceAll(r'\n', '\n')
      .replaceAll(r'\r', '\r')
      .replaceAll(r'\t', '\t')
      .replaceAll(r'\(', '(')
      .replaceAll(r'\)', ')')
      .replaceAll(r'\\', r'\');
}
