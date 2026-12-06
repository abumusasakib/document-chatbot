import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:common/common.dart';
import 'package:path/path.dart' as p;
import 'package:document_chatbot/core_2/util/safe_context.dart';
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';
import 'package:document_chatbot/src/resources/bottomsheet_service/bottomsheet_service.dart';
import 'package:document_chatbot/src/resources/snackbar_service/snackbar_service.dart';

class KnowledgeAssetBottomSheet {
  static Future<void> show(
    BuildContext context, {
    VoidCallback? onAssetLoaded,
  }) async {
    if (!Dependency.sl.isRegistered<AssetIndexLoaderService>() ||
        !Dependency.sl.isRegistered<RagCoordinator>()) {
      return;
    }

    final assetLoader = Dependency.sl.get<AssetIndexLoaderService>();
    final ragCoordinator = Dependency.sl.get<RagCoordinator>();

    await context.safeRunAsync((safeCtx) async {
      final catalog = await safeCtx.guard(assetLoader.loadCatalog());
      final totalChunks = await safeCtx.guard(
        ragCoordinator.ragRepository.getChunkCount(),
      );

      final bottomSheetService = Dependency.sl.isRegistered<BottomSheetService>()
          ? Dependency.sl.get<BottomSheetService>()
          : DefaultBottomSheetService();

      bool isLoadingKnowledge = false;
      int currentChunks = totalChunks;
      final selectedAssets = catalog.map((e) => e.assetPath).toSet();

      safeCtx.safeRun((c) {
        bottomSheetService.showBottomSheet(
          c,
          backgroundColor: Colors.white,
          radius: 20,
          content: StatefulBuilder(
        builder: (ctx, setSheetState) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Knowledge Base Assets',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.teal.shade200, width: 0.8),
                      ),
                      child: Text(
                        '$currentChunks chunks',
                        style: TextStyle(
                          color: Colors.teal.shade800,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      icon: const Icon(Icons.file_upload_outlined, color: Colors.teal, size: 22),
                      tooltip: 'Import Knowledge Base',
                      onPressed: () async {
                        final safeSheetCtx = SafeContext(ctx);
                        final safeParentCtx = SafeContext(context);
                        const channel = MethodChannel('com.example.document_chatbot/file_picker');
                        final filePath = await channel.invokeMethod<String>('pickDocument');
                        if (filePath == null || filePath.isEmpty) return;

                        setSheetState(() => isLoadingKnowledge = true);
                        final imported = await ragCoordinator.ingestAssetIndex(filePath, isFile: true);
                        currentChunks = await ragCoordinator.ragRepository.getChunkCount();
                        setSheetState(() => isLoadingKnowledge = false);

                        safeSheetCtx.safeRun((c) => Navigator.pop(c));
                        safeParentCtx.safeRun((c) {
                          Dependency.sl.get<SnackbarService>().showSnackbar(
                            c,
                            imported > 0
                                ? 'Imported $imported chunks from ${p.basename(filePath)}'
                                : 'No valid index chunks found in ${p.basename(filePath)}',
                            backgroundColor: imported > 0
                                ? Colors.teal.shade700
                                : Colors.orange.shade700,
                          );
                          if (imported > 0) onAssetLoaded?.call();
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.file_download_outlined, color: Colors.teal, size: 22),
                      tooltip: 'Export Knowledge Base',
                      onPressed: () async {
                        final safeParentCtx = SafeContext(context);
                        final exportPath = await ragCoordinator.exportKnowledgeBase();
                        safeParentCtx.safeRun((c) {
                          Dependency.sl.get<SnackbarService>().showSnackbar(
                            c,
                            exportPath != null
                                ? 'Exported to ${p.basename(exportPath)}'
                                : 'Knowledge base is empty',
                            backgroundColor: exportPath != null
                                ? Colors.teal.shade700
                                : Colors.orange.shade700,
                          );
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pre-processed on-device vector indices available for ingestion:',
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
                const Divider(height: 24),
                if (isLoadingKnowledge)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: catalog.length,
                      itemBuilder: (context, index) {
                        final item = catalog[index];
                        final isSelected = selectedAssets.contains(item.assetPath);
                        return Card(
                          elevation: 0,
                          color: Colors.grey.shade50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: isSelected ? Colors.teal.shade300 : Colors.grey.shade200,
                            ),
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          child: CheckboxListTile(
                            value: isSelected,
                            activeColor: Colors.teal,
                            controlAffinity: ListTileControlAffinity.leading,
                            onChanged: (checked) {
                              setSheetState(() {
                                if (checked == true) {
                                  selectedAssets.add(item.assetPath);
                                } else {
                                  selectedAssets.remove(item.assetPath);
                                }
                              });
                            },
                            title: Text(
                              item.name,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                            ),
                            subtitle: Text(
                              '${item.assetPath}\n${item.chunkCount} chunks',
                              style: const TextStyle(fontSize: 11, height: 1.3),
                            ),
                            isThreeLine: true,
                          ),
                        );
                      },
                    ),
                  ),
                if (!isLoadingKnowledge) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.teal,
                            side: const BorderSide(color: Colors.teal),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          icon: const Icon(Icons.upload_file, size: 18),
                          label: const Text('Upload Doc', style: TextStyle(fontSize: 13)),
                          onPressed: () async {
                            final safeSheetCtx = SafeContext(ctx);
                            final safeParentCtx = SafeContext(context);
                            const channel = MethodChannel('com.example.document_chatbot/file_picker');
                            final filePath = await channel.invokeMethod<String>('pickDocument');
                            if (filePath == null || filePath.isEmpty) return;

                            setSheetState(() => isLoadingKnowledge = true);
                            final added = await ragCoordinator.ingestDocument(filePath);
                            currentChunks = await ragCoordinator.ragRepository.getChunkCount();
                            setSheetState(() => isLoadingKnowledge = false);

                            safeSheetCtx.safeRun((c) => Navigator.pop(c));
                            safeParentCtx.safeRun((c) {
                              Dependency.sl.get<SnackbarService>().showSnackbar(
                                c,
                                'Vectorized & added $added chunks from ${p.basename(filePath)}',
                                backgroundColor: Colors.teal.shade700,
                              );
                              onAssetLoaded?.call();
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          icon: const Icon(Icons.download, size: 18),
                          label: Text(
                            'Load (${selectedAssets.length})',
                            style: const TextStyle(fontSize: 13),
                          ),
                          onPressed: selectedAssets.isEmpty
                              ? null
                              : () async {
                                  final safeSheetCtx = SafeContext(ctx);
                                  final safeParentCtx = SafeContext(context);
                                  setSheetState(() => isLoadingKnowledge = true);
                                  int loadedCount = 0;
                                  for (final path in selectedAssets) {
                                    loadedCount += await ragCoordinator.ingestAssetIndex(path);
                                  }
                                  currentChunks = await ragCoordinator.ragRepository.getChunkCount();
                                  setSheetState(() => isLoadingKnowledge = false);

                                  safeSheetCtx.safeRun((c) => Navigator.pop(c));
                                  safeParentCtx.safeRun((c) {
                                    Dependency.sl.get<SnackbarService>().showSnackbar(
                                      c,
                                      'Loaded $loadedCount chunks from ${selectedAssets.length} source(s) into zvec',
                                      backgroundColor: Colors.teal.shade700,
                                    );
                                    onAssetLoaded?.call();
                                  });
                                },
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
        );
      });
    });
  }
}
