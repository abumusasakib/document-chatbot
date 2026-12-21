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
    // none is supplied it derives every text color (body, links, inline
    // code, etc.) from the ambient ThemeData's onSurface/primary colors
    // (near-black/dark), which is illegible on this card's dark green
    // background. [style] (chatComponentTitleStyle, white) is this widget's
    // own intended text color, so thread a legible color through every
    // text-bearing field rather than only bodyStyle, which still left
    // links and inline code dark-on-dark.
    final baseTheme = MarkdownTheme.fromTheme(Theme.of(context));
    final onDark = style?.color ?? Colors.white;
    final markdownTheme = baseTheme.copyWith(
      bodyStyle: style,
      linkStyle: baseTheme.linkStyle.copyWith(
        color: onDark,
        decorationColor: onDark,
      ),
      inlineCodeStyle: baseTheme.inlineCodeStyle.copyWith(
        color: onDark,
        backgroundColor: onDark.withValues(alpha: 0.15),
      ),
      codeBlockStyle: baseTheme.codeBlockStyle.copyWith(color: onDark),
      codeBlockHeaderStyle: baseTheme.codeBlockHeaderStyle.copyWith(
        color: onDark,
      ),
      blockquoteStyle: baseTheme.blockquoteStyle.copyWith(color: onDark),
      tableHeaderStyle: baseTheme.tableHeaderStyle.copyWith(color: onDark),
    );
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
