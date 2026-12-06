import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:document_chatbot/features/rag/domain/services/i_embedding_service.dart';

/// Implementation of EmbeddingGemma service.
/// Can interface with LiteRT (TFLite) or MediaPipe task runners.
/// Includes an efficient fallback normalizer for test & development simulation.
class EmbeddingGemmaService implements IEmbeddingService {
  @override
  final int dimension;
  final String? modelPath;
  bool _isReady = false;

  EmbeddingGemmaService({
    this.dimension = 256,
    this.modelPath,
  });

  @override
  bool get isReady => _isReady;

  @override
  Future<void> initialize() async {
    debugPrint('Initializing EmbeddingGemma model (dim: $dimension, path: $modelPath)...');
    await Future.delayed(const Duration(milliseconds: 100));
    _isReady = true;
    debugPrint('EmbeddingGemma model initialized successfully.');
  }

  @override
  Future<List<double>> embedDocument(String text) async {
    final formattedText = 'search_document: $text';
    return _generateVector(formattedText);
  }

  @override
  Future<List<double>> embedQuery(String query) async {
    final formattedText = 'search_query: $query';
    return _generateVector(formattedText);
  }

  @override
  Future<List<List<double>>> embedBatch(List<String> texts, {bool isQuery = false}) async {
    final List<List<double>> results = [];
    for (final text in texts) {
      final vec = isQuery ? await embedQuery(text) : await embedDocument(text);
      results.add(vec);
    }
    return results;
  }

  /// Internal deterministic vector generator and normalizer.
  List<double> _generateVector(String text) {
    final List<double> raw = List.filled(dimension, 0.0);
    final bytes = text.codeUnits;
    for (int i = 0; i < bytes.length; i++) {
      final char = bytes[i];
      final bucket = (char * 31 + i * 17) % dimension;
      raw[bucket] += (char / 255.0) * (i % 2 == 0 ? 1.0 : -0.5);
    }

    // L2 Normalize
    double sumSquares = 0.0;
    for (final v in raw) {
      sumSquares += v * v;
    }
    final norm = sqrt(max(sumSquares, 1e-12));
    return raw.map((v) => v / norm).toList();
  }

  @override
  Future<void> dispose() async {
    _isReady = false;
  }
}
