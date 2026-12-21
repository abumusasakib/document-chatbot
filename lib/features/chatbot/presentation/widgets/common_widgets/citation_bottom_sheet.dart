import 'package:flutter/material.dart';
import 'package:common/common.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/lang/localization_extension.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';
import 'package:document_chatbot/src/resources/bottomsheet_service/bottomsheet_service.dart';

class CitationBottomSheet {
  static Future<void> show(BuildContext context, SearchResultEntity citation) async {
    final bottomSheetService = Dependency.sl.isRegistered<BottomSheetService>()
        ? Dependency.sl.get<BottomSheetService>()
        : DefaultBottomSheetService();

    await bottomSheetService.showBottomSheet(
      context,
      backgroundColor: Colors.white,
      radius: 20,
      content: Builder(
        builder: (ctx) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        citation.chunk.documentTitle,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        // citation.score is a hybrid ranking score (cosine
                        // similarity plus lexical-match boosts), not a strict
                        // probability — it can exceed 1.0 when a chunk scores
                        // well on both signals. Clamp for display since this
                        // badge is presented to the user as a percentage.
                        '${ctx.tr.score}: ${(citation.score.clamp(0.0, 1.0) * 100).toStringAsFixed(1)}%',
                        style: TextStyle(color: Colors.teal.shade800, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${ctx.tr.section}: ${citation.chunk.sectionHeader}',
                  style: TextStyle(color: Colors.grey.shade600, fontStyle: FontStyle.italic),
                ),
                const Divider(height: 24),
                Expanded(
                  child: SingleChildScrollView(
                    child: StreamingMarkdown.static(
                      data: citation.chunk.content,
                      selectable: true,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(ctx.tr.close),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
