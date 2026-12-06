import 'package:flutter/material.dart';

/// Show a generic popup menu positioned relative to [context]'s render box.
///
/// Returns the selected value or null if dismissed. The optional [display]
/// function maps each option to a display label; by default it returns the
/// option itself.
Future<String?> showDropdownMenu(
  BuildContext context,
  List<String> options, {
  String Function(String)? display,
}) async {
  display ??= (s) => s;
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final offset = renderBox.localToGlobal(Offset.zero);
  final size = renderBox.size;

  final String? selectedValue = await showMenu<String>(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      offset.dy + size.height + 200, // estimated height of menu
    ),
    items: options.map((String value) {
      return PopupMenuItem<String>(
        value: value,
        child: SizedBox(
          width: size.width, // Match width of the dropdown widget
          child: Text(display!(value)),
        ),
      );
    }).toList(),
  );

  return selectedValue;
}
