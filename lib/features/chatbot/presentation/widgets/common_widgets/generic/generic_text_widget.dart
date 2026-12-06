import 'package:flutter/material.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/chatbot_response_text_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';
import 'package:document_chatbot/lang/localization_extension.dart';

class GenericTextWidget extends StatelessWidget {
  final String text;
  final MarkdownStreamController? streamController;
  final MarkdownCitationBuilder? citationBuilder;
  final MarkdownCitationCallback? onTapCitation;

  const GenericTextWidget({
    super.key,
    required this.text,
    this.streamController,
    this.citationBuilder,
    this.onTapCitation,
  });

  @override
  Widget build(BuildContext context) {
    return ChatbotResponseTextWidget(
      text: context.oldTr(text),
      chatCardShapeBorder: chatbotCardShapeBorder,
      streamController: streamController,
      citationBuilder: citationBuilder,
      onTapCitation: onTapCitation,
    );
  }
}
