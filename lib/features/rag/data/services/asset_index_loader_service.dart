import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

class KnowledgeAssetItem {
  final String name;
  final String assetPath;
  final int chunkCount;

  const KnowledgeAssetItem({
    required this.name,
    required this.assetPath,
    required this.chunkCount,
  });
}

@lazySingleton
class AssetIndexLoaderService {
  /// Loads index catalog from assets/knowledge/manifest.json
  Future<List<KnowledgeAssetItem>> loadCatalog() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/knowledge/manifest.json');
      final Map<String, dynamic> data = jsonDecode(jsonStr);
      final List<dynamic> list = data['catalog'] ?? [];
      return list.map((item) {
        return KnowledgeAssetItem(
          name: item['name'] as String,
          assetPath: item['file'] as String,
          chunkCount: item['chunk_count'] as int,
        );
      }).toList();
    } catch (e) {
      return const [
        KnowledgeAssetItem(
          name: 'SharedContext Knowledge Base',
          assetPath: 'assets/knowledge/index_shared_context.json',
          chunkCount: 2099,
        ),
        KnowledgeAssetItem(
          name: 'CloudCampBD-MCP Knowledge Base',
          assetPath: 'assets/knowledge/index_cloudcamp_mcp.json',
          chunkCount: 1481,
        ),
      ];
    }
  }

  /// Parses an index JSON file (same schema as Python GPTSimpleVectorIndex / LlamaIndex)
  List<DocumentChunkEntity> parseIndexJsonString(String jsonStr) {
    final Map<String, dynamic> data = jsonDecode(jsonStr);
    final docstore = data['docstore']?['__data__']?['docs'] as Map<String, dynamic>?;
    if (docstore == null) return [];

    final List<DocumentChunkEntity> chunks = [];
    int index = 0;

    docstore.forEach((nodeId, docData) {
      final text = docData['text'] as String? ?? '';
      final extraInfo = docData['extra_info'] as Map<String, dynamic>? ?? {};
      final title = extraInfo['title'] as String? ?? 'Document';
      final header = extraInfo['header'] as String? ?? 'Overview';
      final sourcePath = extraInfo['source_path'] as String? ?? '';

      chunks.add(DocumentChunkEntity(
        id: nodeId,
        sourcePath: sourcePath,
        documentTitle: title,
        sectionHeader: header,
        content: text,
        chunkIndex: index++,
        tokenEstimate: (text.length / 4).round(),
      ));
    });

    return chunks;
  }

  /// Loads and parses an index JSON directly from Flutter app assets
  Future<List<DocumentChunkEntity>> loadChunksFromAsset(String assetPath) async {
    final jsonStr = await rootBundle.loadString(assetPath);
    return parseIndexJsonString(jsonStr);
  }

  /// Serializes [chunks] into the portable `docstore.__data__.docs` index JSON schema.
  String buildIndexJsonString(
    List<DocumentChunkEntity> chunks, {
    String indexName = 'exported_knowledge_base',
  }) {
    final nodesDict = <String, String>{};
    final docNodes = <String>[];
    final docs = <String, dynamic>{};
    const docId = 'exported_doc';

    for (final c in chunks) {
      nodesDict[c.id] = c.id;
      docNodes.add(c.id);
      docs[c.id] = {
        'text': c.content,
        'doc_id': docId,
        'extra_info': {
          'title': c.documentTitle,
          'header': c.sectionHeader,
          'source_path': c.sourcePath,
          'chunk_index': c.chunkIndex,
        },
      };
    }

    return const JsonEncoder.withIndent('  ').convert({
      'index_struct': {
        '__type__': 'simple_dict',
        '__data__': {
          'index_id': 'export_${DateTime.now().millisecondsSinceEpoch}',
          'index_name': indexName,
          'summary': 'Knowledge index for $indexName',
          'nodes_dict': nodesDict,
          'doc_id_dict': {docId: docNodes},
          'embeddings_dict': <String, dynamic>{},
        },
      },
      'docstore': {
        '__type__': 'simple',
        '__data__': {'docs': docs},
      },
    });
  }
}
