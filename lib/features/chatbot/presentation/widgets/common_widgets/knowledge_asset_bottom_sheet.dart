import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:common/common.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;
import 'package:document_chatbot/core_2/util/safe_context.dart';
import 'package:document_chatbot/features/rag/data/services/asset_index_loader_service.dart';
import 'package:document_chatbot/features/rag/data/services/rag_coordinator.dart';
import 'package:document_chatbot/src/resources/bottomsheet_service/bottomsheet_service.dart';
import 'package:document_chatbot/src/resources/snackbar_service/snackbar_service.dart';

/// Entry point: fetches the data the sheet needs, then hands off to
/// [_KnowledgeAssetSheet] for presentation. Kept as a thin static
/// orchestrator so call sites don't need to know how the sheet is built.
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

      safeCtx.safeRun((c) {
        bottomSheetService.showBottomSheet(
          c,
          backgroundColor: Colors.white,
          radius: 20,
          content: BlocProvider(
            create: (_) => _KnowledgeSheetCubit(
              ragCoordinator: ragCoordinator,
              initialChunkCount: totalChunks,
              initialSelectedAssets: catalog.map((e) => e.assetPath).toSet(),
            ),
            child: _KnowledgeAssetSheet(
              catalog: catalog,
              parentContext: SafeContext(context),
              onAssetLoaded: onAssetLoaded,
            ),
          ),
        );
      });
    });
  }
}

const _tealAccent = Colors.teal;

/// Outcome of an ingest/export action, surfaced once via [_KnowledgeSheetState]
/// so the widget can react (pop the sheet, show a snackbar) and then
/// acknowledge it so it isn't replayed on the next rebuild.
class _ActionResult extends Equatable {
  final String message;
  final bool success;

  const _ActionResult(this.message, this.success);

  @override
  List<Object?> get props => [message, success];
}

class _KnowledgeSheetState extends Equatable {
  final bool isLoading;
  final int currentChunks;
  final Set<String> selectedAssets;
  final _ActionResult? pendingResult;

  const _KnowledgeSheetState({
    required this.isLoading,
    required this.currentChunks,
    required this.selectedAssets,
    this.pendingResult,
  });

  _KnowledgeSheetState copyWith({
    bool? isLoading,
    int? currentChunks,
    Set<String>? selectedAssets,
    _ActionResult? pendingResult,
    bool clearPendingResult = false,
  }) {
    return _KnowledgeSheetState(
      isLoading: isLoading ?? this.isLoading,
      currentChunks: currentChunks ?? this.currentChunks,
      selectedAssets: selectedAssets ?? this.selectedAssets,
      pendingResult: clearPendingResult ? null : (pendingResult ?? this.pendingResult),
    );
  }

  @override
  List<Object?> get props => [isLoading, currentChunks, selectedAssets, pendingResult];
}

/// Holds the sheet's ingest/export business logic so the widget stays a
/// pure function of state. Scoped to a single sheet instance (created by
/// the local [BlocProvider] above), not DI-registered, since its state has
/// no lifetime beyond the bottom sheet itself.
class _KnowledgeSheetCubit extends Cubit<_KnowledgeSheetState> {
  final RagCoordinator ragCoordinator;

  _KnowledgeSheetCubit({
    required this.ragCoordinator,
    required int initialChunkCount,
    required Set<String> initialSelectedAssets,
  }) : super(
          _KnowledgeSheetState(
            isLoading: false,
            currentChunks: initialChunkCount,
            selectedAssets: initialSelectedAssets,
          ),
        );

  void toggleAsset(String assetPath, bool selected) {
    final updated = Set<String>.from(state.selectedAssets);
    if (selected) {
      updated.add(assetPath);
    } else {
      updated.remove(assetPath);
    }
    emit(state.copyWith(selectedAssets: updated));
  }

  /// Shared shape for the three ingest flows (import index, upload doc,
  /// load selected). Each only differs in *what* to ingest and *how* to
  /// phrase the result, so that's all callers need to supply.
  Future<void> _runIngestAction({
    required Future<int> Function() ingest,
    required String Function(int count) successMessage,
    String? zeroCountMessage,
  }) async {
    emit(state.copyWith(isLoading: true));
    final count = await ingest();
    final total = await ragCoordinator.ragRepository.getChunkCount();
    final isSuccess = count > 0;
    emit(
      state.copyWith(
        isLoading: false,
        currentChunks: total,
        pendingResult: _ActionResult(
          isSuccess ? successMessage(count) : (zeroCountMessage ?? successMessage(count)),
          isSuccess,
        ),
      ),
    );
  }

  Future<void> importIndex(String filePath) => _runIngestAction(
        ingest: () => ragCoordinator.ingestAssetIndex(filePath, isFile: true),
        successMessage: (count) => 'Imported $count chunks from ${p.basename(filePath)}',
        zeroCountMessage: 'No valid index chunks found in ${p.basename(filePath)}',
      );

  Future<void> uploadDocument(String filePath) => _runIngestAction(
        ingest: () => ragCoordinator.ingestDocument(filePath),
        successMessage: (count) => 'Vectorized & added $count chunks from ${p.basename(filePath)}',
      );

  Future<void> loadSelected() {
    final paths = state.selectedAssets.toList();
    return _runIngestAction(
      ingest: () async {
        var loaded = 0;
        for (final path in paths) {
          loaded += await ragCoordinator.ingestAssetIndex(path);
        }
        return loaded;
      },
      successMessage: (count) => 'Loaded $count chunks from ${paths.length} source(s) into zvec',
    );
  }

  Future<void> exportKnowledgeBase() async {
    final exportPath = await ragCoordinator.exportKnowledgeBase();
    emit(
      state.copyWith(
        pendingResult: _ActionResult(
          exportPath != null ? 'Exported to ${p.basename(exportPath)}' : 'Knowledge base is empty',
          exportPath != null,
        ),
      ),
    );
  }

  void acknowledgeResult() => emit(state.copyWith(clearPendingResult: true));
}

/// The bottom sheet's own content. Purely a function of [_KnowledgeSheetState]
/// via [BlocConsumer] — the only imperative bit left is reacting to a
/// finished action (pop + snackbar), which is inherently a one-off
/// side-effect rather than state.
class _KnowledgeAssetSheet extends StatelessWidget {
  static const _filePickerChannel = MethodChannel('com.example.document_chatbot/file_picker');

  final List<KnowledgeAssetItem> catalog;
  final SafeContext parentContext;
  final VoidCallback? onAssetLoaded;

  const _KnowledgeAssetSheet({
    required this.catalog,
    required this.parentContext,
    this.onAssetLoaded,
  });

  static Future<String?> _pickDocumentPath() {
    return _filePickerChannel.invokeMethod<String>('pickDocument');
  }

  Future<void> _importIndex(BuildContext context) async {
    final safeCtx = SafeContext(context);
    final filePath = await _pickDocumentPath();
    if (filePath == null || filePath.isEmpty) return;
    safeCtx.safeRun((c) => c.read<_KnowledgeSheetCubit>().importIndex(filePath));
  }

  Future<void> _uploadDocument(BuildContext context) async {
    final safeCtx = SafeContext(context);
    final filePath = await _pickDocumentPath();
    if (filePath == null || filePath.isEmpty) return;
    safeCtx.safeRun((c) => c.read<_KnowledgeSheetCubit>().uploadDocument(filePath));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<_KnowledgeSheetCubit, _KnowledgeSheetState>(
      listenWhen: (previous, current) => current.pendingResult != null,
      listener: (context, state) {
        final result = state.pendingResult!;
        final cubit = context.read<_KnowledgeSheetCubit>();
        Navigator.pop(context);
        parentContext.safeRun((c) {
          Dependency.sl.get<SnackbarService>().showSnackbar(
                c,
                result.message,
                backgroundColor: result.success ? Colors.teal.shade700 : Colors.orange.shade700,
              );
          if (result.success) onAssetLoaded?.call();
        });
        cubit.acknowledgeResult();
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Knowledge Base Assets',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pre-processed on-device vector indices available for ingestion:',
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _ChunkBadge(chunkCount: state.currentChunks),
                  Wrap(
                    spacing: 4,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.file_upload_outlined, color: _tealAccent, size: 22),
                        tooltip: 'Import a pre-built index (.json)',
                        onPressed: state.isLoading ? null : () => _importIndex(context),
                      ),
                      IconButton(
                        icon: const Icon(Icons.file_download_outlined, color: _tealAccent, size: 22),
                        tooltip: 'Export current knowledge base',
                        onPressed: state.isLoading
                            ? null
                            : () => context.read<_KnowledgeSheetCubit>().exportKnowledgeBase(),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 12),
              if (state.isLoading)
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
                      final isSelected = state.selectedAssets.contains(item.assetPath);
                      return _AssetTile(
                        item: item,
                        isSelected: isSelected,
                        onChanged: (checked) =>
                            context.read<_KnowledgeSheetCubit>().toggleAsset(item.assetPath, checked),
                      );
                    },
                  ),
                ),
              if (!state.isLoading) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _tealAccent,
                          side: const BorderSide(color: _tealAccent),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.upload_file, size: 18),
                        label: const Text('Upload Doc', style: TextStyle(fontSize: 13)),
                        onPressed: () => _uploadDocument(context),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _tealAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.download, size: 18),
                        label: Text(
                          'Load (${state.selectedAssets.length})',
                          style: const TextStyle(fontSize: 13),
                        ),
                        onPressed: state.selectedAssets.isEmpty
                            ? null
                            : () => context.read<_KnowledgeSheetCubit>().loadSelected(),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ChunkBadge extends StatelessWidget {
  final int chunkCount;

  const _ChunkBadge({required this.chunkCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade200, width: 0.8),
      ),
      child: Text(
        '$chunkCount chunks',
        style: TextStyle(
          color: Colors.teal.shade800,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _AssetTile extends StatelessWidget {
  final KnowledgeAssetItem item;
  final bool isSelected;
  final ValueChanged<bool> onChanged;

  const _AssetTile({
    required this.item,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isSelected ? Colors.teal.shade300 : Colors.grey.shade200),
      ),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: CheckboxListTile(
        value: isSelected,
        activeColor: _tealAccent,
        controlAffinity: ListTileControlAffinity.leading,
        onChanged: (checked) => onChanged(checked ?? false),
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
  }
}
