import 'package:flutter/material.dart';
import 'package:common/common.dart';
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
                        '${ctx.tr.score}: ${(citation.score * 100).toStringAsFixed(1)}%',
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
                    child: Text(
                      citation.chunk.content,
                      style: const TextStyle(fontSize: 14, height: 1.5),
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
