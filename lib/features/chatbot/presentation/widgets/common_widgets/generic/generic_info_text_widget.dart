import 'package:flutter/material.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/citation_bottom_sheet.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/time_stamp_widget.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';

class GenericInfoTextWidget extends StatelessWidget {
  final String text;
  final List<SearchResultEntity> citations;
  final MarkdownStreamController? streamController;

  const GenericInfoTextWidget({
    required this.text,
    this.citations = const [],
    this.streamController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 21, top: 10, bottom: 20, right: 84),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TimeStampWidget(padding: EdgeInsets.only(left: 30, bottom: 2)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ChatIconWidget(),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GenericTextWidget(
                      text: text,
                      streamController: streamController,
                      onTapCitation: citations.isEmpty
                          ? null
                          : (label) {
                              final index = int.tryParse(label.trim());
                              if (index != null &&
                                  index >= 1 &&
                                  index <= citations.length) {
                                final sorted = [...citations]
                                  ..sort((a, b) => b.score.compareTo(a.score));
                                CitationBottomSheet.show(
                                  context,
                                  sorted[index - 1],
                                );
                              }
                            },
                    ),
                    if (citations.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Builder(
                          builder: (context) {
                            final sortedCitations = [...citations]
                              ..sort((a, b) => b.score.compareTo(a.score));
                            final titleCounts = <String, int>{};
                            for (final c in sortedCitations) {
                              titleCounts[c.chunk.documentTitle] =
                                  (titleCounts[c.chunk.documentTitle] ?? 0) + 1;
                            }
                            return Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: sortedCitations.map((citation) {
                                final title = citation.chunk.documentTitle;
                                final section = citation.chunk.sectionHeader;
                                final hasDuplicateTitle =
                                    (titleCounts[title] ?? 0) > 1;
                                return ActionChip(
                                  avatar: const Icon(
                                    Icons.description_outlined,
                                    size: 14,
                                    color: Colors.teal,
                                  ),
                                  label: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        title,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.teal,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      if (hasDuplicateTitle &&
                                          section.isNotEmpty)
                                        Text(
                                          section,
                                          style: TextStyle(
                                            fontSize: 9.5,
                                            color: Colors.teal.shade700,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                    ],
                                  ),
                                  backgroundColor: Colors.teal.shade50,
                                  side: BorderSide(
                                    color: Colors.teal.shade200,
                                    width: 0.8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 0,
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  onPressed: () => CitationBottomSheet.show(
                                    context,
                                    citation,
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
