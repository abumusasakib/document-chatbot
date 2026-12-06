import 'package:flutter/material.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

class ChatbotResponseTextWidget extends StatelessWidget {
  final String text;
  final BorderRadius chatCardShapeBorder;
  final Color? color;
  final Color? shadowColor;
  final Color? borderColor;
  final TextStyle? style;
  final EdgeInsetsGeometry padding;
  final double width;
  final MarkdownStreamController? streamController;
  final MarkdownCitationBuilder? citationBuilder;
  final MarkdownCitationCallback? onTapCitation;

  const ChatbotResponseTextWidget({
    super.key,
    required this.text,
    required this.chatCardShapeBorder,
    this.color = ChatbotColor.chatbotCardColor,
    this.shadowColor = ChatbotColor.cardShadowColor,
    this.borderColor = ChatbotColor.chatbotCardColor,
    this.width = 1.0,
    this.style = chatComponentTitleStyle,
    this.padding = const EdgeInsets.fromLTRB(14.0, 11.0, 14.0, 9.0),
    this.streamController,
    this.citationBuilder,
    this.onTapCitation,
  });

  @override
  Widget build(BuildContext context) {
    final widgetWidth = (MediaQuery.of(context).size.width) - 165;
    // StreamingMarkdown takes a MarkdownTheme, not a plain TextStyle — when
    // none is supplied it derives its body color from the ambient
    // ThemeData's onSurface color (near-black), which is illegible on this
    // card's dark green background. [style] (chatComponentTitleStyle, white)
    // is this widget's own intended text color, so thread it through here
    // rather than let the markdown renderer pick its own fallback.
    final markdownTheme = MarkdownTheme.fromTheme(
      Theme.of(context),
    ).copyWith(bodyStyle: style);
    return Align(
      alignment: Alignment.topLeft,
      child: Card(
        shadowColor: shadowColor,
        semanticContainer: false,
        color: color!,
        elevation: 8,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: borderColor!, width: width),
          borderRadius: chatCardShapeBorder,
        ),
        child: Padding(
          padding: padding,
          child: Container(
            constraints: BoxConstraints(maxWidth: widgetWidth),
            decoration: BoxDecoration(borderRadius: chatCardShapeBorder),
            child: streamController != null
                ? StreamingMarkdown(
                    controller: streamController!,
                    selectable: true,
                    theme: markdownTheme,
                    citationBuilder: citationBuilder,
                    onTapCitation: onTapCitation,
                  )
                : StreamingMarkdown.static(
                    data: text,
                    selectable: true,
                    theme: markdownTheme,
                    citationBuilder: citationBuilder,
                    onTapCitation: onTapCitation,
                  ),
          ),
        ),
      ),
    );
  }
}
