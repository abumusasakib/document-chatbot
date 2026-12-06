import 'package:flutter/material.dart';

/// A small label widget used above form fields. Uses Theme-based styling and
/// has an optional required symbol.
class LabelWidget extends StatelessWidget {
  const LabelWidget(
    this.number,
    this.text, {
    super.key,
    this.requiredSymbol = false,
    this.requiredSpacing = 4.0,
  });

  final String number;
  final String text;
  final bool requiredSymbol;
  final double requiredSpacing;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.only(left: 12.0, bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: <Widget>[
          Text(
            number,
            textAlign: TextAlign.left,
            style: TextStyle(
              color: primary,
              fontSize: 11.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 4.0),
          Text(
            text,
            textAlign: TextAlign.left,
            style: TextStyle(
              color: primary,
              fontSize: 13.0,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: requiredSpacing),
          if (requiredSymbol)
            Text(
              '*',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: const Color.fromRGBO(255, 0, 0, 0.67),
                fontSize: 13.0,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
    );
  }
}
