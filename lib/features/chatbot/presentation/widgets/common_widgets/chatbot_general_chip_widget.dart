import 'package:flutter/material.dart';

class ChatbotGeneralChipWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final BorderSide? side;
  final OutlinedBorder? shape;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  const ChatbotGeneralChipWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.side,
    this.shape,
    this.textStyle,
    this.backgroundColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      shape: shape,
      side: side,
      label: Text(title, style: textStyle),
      backgroundColor: backgroundColor,
      padding: padding,
    );
  }
}
