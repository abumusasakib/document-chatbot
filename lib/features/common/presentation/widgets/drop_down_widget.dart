import 'package:flutter/material.dart';
import 'label_widget.dart';

class DropdownWidget extends StatelessWidget {
  final String? hintText;
  final void Function(BuildContext context)? onTap;
  final String? value;
  final String label;
  final String no;
  final bool required;

  const DropdownWidget({
    super.key,
    this.hintText,
    required this.onTap,
    this.value,
    required this.label,
    required this.no,
    this.required = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label.isNotEmpty) LabelWidget(no, label, requiredSymbol: required),
        SizedBox(
          height: 36.0,
          child: Builder(
            builder: (textFieldContext) {
              return TextField(
                controller: value == null
                    ? null
                    : TextEditingController(text: value),
                style: Theme.of(context).textTheme.bodyMedium,
                readOnly: true,
                onTap: onTap != null ? () => onTap!(textFieldContext) : null,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: hintText,
                  contentPadding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 9.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  suffixIcon: Icon(
                    Icons.arrow_drop_down,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
