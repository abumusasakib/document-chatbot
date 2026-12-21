import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:zvec/zvec.dart';
import 'package:document_chatbot/features/rag/data/datasource/local/vector_local_datasource.dart';
import 'package:document_chatbot/features/rag/data/model/document_chunk_model.dart';

class VectorLocalDataSourceImpl implements VectorLocalDataSource {
  final int dimension;
  final String collectionName;
  Collection? _collection;
  final Map<String, DocumentChunkModel> _metadataCache = {};
  bool _isNativeZvecAvailable = false;
  bool _initialized = false;

  /// Whether to attempt opening the native zvec FFI index at all. Disable
  /// in test environments (no compiled zvec dylib for the host platform is
  /// bundled with the Flutter engine there) to skip straight to the
  /// in-process cosine fallback instead of always failing the native path
  /// first and logging a dlopen error on every test run.
  final bool enableNativeZvec;

  VectorLocalDataSourceImpl({
    this.dimension = 256,
    this.collectionName = 'document_knowledge_base',
    this.enableNativeZvec = true,
  });

  @override
  Future<void> initialize() async {
    if (_initialized) return;

    if (!enableNativeZvec) {
      _isNativeZvecAvailable = false;
      _initialized = true;
      return;
    }

    try {
      try {
        Zvec.initialize();
      } catch (initErr) {
        debugPrint('Zvec.initialize() note: $initErr');
      }

      final docDir = await getApplicationDocumentsDirectory();
      final dbPath = p.join(docDir.path, 'zvec_data', collectionName);
      final dir = Directory(dbPath);

      final schema = CollectionSchema(
        name: collectionName,
        fields: [
          VectorSchema(
            'embedding',
            dimension,
            indexParams: FlatIndexParams(),
          ),
          FieldSchema(
            name: 'title',
            dataType: DataType.string,
          ),
          FieldSchema(
            name: 'header',
            dataType: DataType.string,
          ),
        ],
      );

      // zvec expects the path to NOT exist on create, or to exist on open.
      if (await dir.exists()) {
        try {
          _collection = Collection.open(dbPath);
        } catch (_) {
          // If existing directory is corrupt or incompatible, recreate cleanly
          await dir.delete(recursive: true);
          _collection = Collection.createAndOpen(dbPath, schema);
        }
      } else {
        // Ensure parent directory exists, but do NOT create the collection target directory itself
        if (!await dir.parent.exists()) {
          await dir.parent.create(recursive: true);
        }
        _collection = Collection.createAndOpen(dbPath, schema);
      }
      _isNativeZvecAvailable = true;
      debugPrint('zvec native collection opened successfully at $dbPath');
    } catch (e) {
      debugPrint('Native zvec FFI not available in current environment ($e). Using in-process cosine index.');
      _isNativeZvecAvailable = false;
    } finally {
      _initialized = true;
    }
  }

  @override
  Future<void> insertChunks(List<DocumentChunkModel> chunks) async {
    for (final chunk in chunks) {
      if (chunk.embedding == null) continue;
      _metadataCache[chunk.id] = chunk;
    }

    if (_isNativeZvecAvailable && _collection != null) {
      try {
        final List<Doc> docs = [];
        for (final chunk in chunks) {
          if (chunk.embedding == null) continue;
          final doc = Doc(id: chunk.id)
            ..setVector('embedding', Float32List.fromList(chunk.embedding!))
            ..setField('title', chunk.documentTitle)
            ..setField('header', chunk.sectionHeader);
          docs.add(doc);
        }
        if (docs.isNotEmpty) {
          _collection!.insert(docs);
        }
      } catch (e) {
        debugPrint('Error inserting into native zvec: $e');
      }
    }
  }

  @override
  Future<List<Map<String, dynamic>>> searchSimilar({
    required List<double> queryVector,
    String? queryText,
    int topK = 5,
    double minScore = 0.15,
  }) async {
    final keywords = _extractKeywords(queryText);
    final isDefinitionQuery = _isDefinitionQuery(queryText);
    final Map<String, Map<String, dynamic>> scoredById = {};

    if (_isNativeZvecAvailable && _collection != null) {
      try {
        final query = VectorQuery(
          fieldName: 'embedding',
          vector: Float32List.fromList(queryVector),
          topk: topK * 2,
        );

        final queryResults = _collection!.query(query);

        for (final doc in queryResults) {
          final chunk = _metadataCache[doc.pk];
          if (chunk != null) {
            final hybridScore = _applyLexicalBoost(
              doc.score,
              chunk,
              keywords,
              isDefinitionQuery: isDefinitionQuery,
            );
            scoredById[chunk.id] = {
              'chunk': chunk,
              'score': hybridScore,
            };
          }
        }
      } catch (e) {
        debugPrint('zvec native query error: $e. Falling back to internal Cosine index.');
      }
    }

    // Cosine similarity + keyword hybrid scan over metadata cache
    for (final chunk in _metadataCache.values) {
      if (chunk.embedding == null) continue;
      final vectorScore = _cosineSimilarity(queryVector, chunk.embedding!);
      final hybridScore = _applyLexicalBoost(
        vectorScore,
        chunk,
        keywords,
        isDefinitionQuery: isDefinitionQuery,
      );
      if (hybridScore >= minScore) {
        final existing = scoredById[chunk.id];
        if (existing == null || hybridScore > (existing['score'] as double)) {
          scoredById[chunk.id] = {
            'chunk': chunk,
            'score': hybridScore,
          };
        }
      }
    }

    final results = scoredById.values.toList()
      ..sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));
    return results.take(topK).toList();
  }

  static const Set<String> _stopWords = {
    'what', 'which', 'who', 'whom', 'whose', 'where', 'when', 'why', 'how',
    'the', 'and', 'for', 'are', 'was', 'were', 'been', 'being', 'have', 'has',
    'had', 'does', 'did', 'doing', 'will', 'would', 'should', 'could', 'can',
    'may', 'might', 'must', 'this', 'that', 'these', 'those', 'with', 'from',
    'about', 'into', 'through', 'during', 'before', 'after', 'above', 'below',
    'tell', 'explain', 'give', 'show', 'find', 'list',
  };

  List<String> _extractKeywords(String? queryText) {
    if (queryText == null || queryText.trim().isEmpty) return const [];
    return queryText
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 3 && !_stopWords.contains(w))
        .toSet()
        .toList();
  }

  bool _isDefinitionQuery(String? queryText) {
    if (queryText == null) return false;
    final lower = queryText.toLowerCase().trim();
    return lower.startsWith('what is ') ||
        lower.startsWith('what are ') ||
        lower.startsWith('define ') ||
        lower.startsWith('explain ');
  }

  double _applyLexicalBoost(
    double baseScore,
    DocumentChunkModel chunk,
    List<String> keywords, {
    bool isDefinitionQuery = false,
  }) {
    if (keywords.isEmpty) return baseScore;

    final headerLower = chunk.sectionHeader.toLowerCase();
    final titleLower = chunk.documentTitle.toLowerCase();
    final contentLower = chunk.content.toLowerCase();

    int headerMatches = 0;
    int contentMatches = 0;
    for (final kw in keywords) {
      if (headerLower.contains(kw) || titleLower.contains(kw)) {
        headerMatches++;
      }
      if (contentLower.contains(kw)) {
        contentMatches++;
      }
    }

    if (headerMatches == 0 && contentMatches == 0) return baseScore;

    final headerBoost = (headerMatches / keywords.length) * 0.35;
    final contentBoost = (contentMatches / keywords.length) * 0.25;
    final overviewBoost = (isDefinitionQuery &&
            headerMatches > 0 &&
            (RegExp(r'\bwhat\b.*\bis\b').hasMatch(headerLower) ||
                headerLower.contains('overview') ||
                headerLower.contains('introduction') ||
                headerLower.contains('about ')))
        ? 0.25
        : 0.0;
    return baseScore.clamp(0.0, 1.0) + headerBoost + contentBoost + overviewBoost;
  }

  double _cosineSimilarity(List<double> v1, List<double> v2) {
    if (v1.length != v2.length) return 0.0;
    double dot = 0.0;
    double norm1 = 0.0;
    double norm2 = 0.0;
    for (int i = 0; i < v1.length; i++) {
      dot += v1[i] * v2[i];
      norm1 += v1[i] * v1[i];
      norm2 += v2[i] * v2[i];
    }
    final denom = sqrt(norm1) * sqrt(norm2);
    if (denom < 1e-12) return 0.0;
    return dot / denom;
  }

  @override
  Future<int> getChunkCount() async => _metadataCache.length;

  @override
  Future<List<DocumentChunkModel>> getAllChunks() async =>
      _metadataCache.values.toList();

  @override
  Future<List<DocumentChunkModel>> getChunksByDocumentTitle(String title) async {
    final cleanTitle = title.trim().toLowerCase();
    return _metadataCache.values.where((c) {
      final docTitle = c.documentTitle.trim().toLowerCase();
      return docTitle == cleanTitle ||
          docTitle.contains(cleanTitle) ||
          cleanTitle.contains(docTitle);
    }).toList();
  }

  @override
  Future<void> clearAll() async {
    _metadataCache.clear();
  }

  @override
  Future<void> close() async {
    _collection?.close();
    _collection = null;
    _initialized = false;
  }
}
