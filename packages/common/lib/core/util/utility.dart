import 'dart:developer';
import 'package:intl/intl.dart';

// Utility helpers used across the app

String formateCurrency(
  dynamic value, {
  String symbol = '',
  String? locale,
  bool showDecimals = false,
  String fallback = '-',
}) {
  if (value == null) return fallback;
  double? doubleValue;

  if (value is num) {
    doubleValue = value.toDouble();
  } else if (value is String) {
    final cleaned = value.replaceAll(',', '').trim();
    if (cleaned.isEmpty) return fallback;
    doubleValue = double.tryParse(cleaned);
  }

  if (doubleValue != null && locale != null) {
    try {
      final formatter = NumberFormat.currency(
        locale: locale,
        symbol: symbol,
        decimalDigits: showDecimals ? 2 : 0,
      );
      return formatter.format(doubleValue);
    } catch (e, s) {
      log('formateCurrency: error: $e', name: 'utility', error: e, stackTrace: s);
    }
  }

  // Normalize to string and strip decimals if present (caller often passes integral part)
  final s = value is String ? value : value.toString();
  final integral = s.split('.').first.replaceAll(',', '');
  if (integral.isEmpty) return fallback;
  // Keep sign if present
  final sign = integral.startsWith('-') ? '-' : '';
  var digits = integral.replaceAll('-', '');

  String result;
  // If short, just return
  if (digits.length <= 3) {
    result = sign + digits;
  } else {
    // Use Indian-style grouping: last 3 digits, then groups of 2
    final last3 = digits.substring(digits.length - 3);
    final rest = digits.substring(0, digits.length - 3);
    final groups = <String>[];
    int i = rest.length;
    while (i > 0) {
      final start = (i - 2) < 0 ? 0 : i - 2;
      groups.insert(0, rest.substring(start, i));
      i -= 2;
    }
    final buf = StringBuffer();
    buf.writeAll(groups, ',');
    buf.write(',');
    buf.write(last3);
    result = sign + buf.toString();
  }

  if (showDecimals) {
    final decimalPart = s.contains('.') ? s.split('.').last : '00';
    final truncatedDec = decimalPart.length >= 2
        ? decimalPart.substring(0, 2)
        : decimalPart.padRight(2, '0');
    return '$symbol$result.$truncatedDec';
  }
  return symbol + result;
}

String allWordsFirstLetterCapitilize(String? str) {
  if (str == null || str.isEmpty) {
    return "No Name";
  }
  str = str.trim();
  str = str
      .replaceAll(RegExp(r"\s+\b"), " ")
      .replaceAll(RegExp(r",+\b"), ", ")
      .replaceAll(RegExp(r"\.+\b"), ". ")
      .replaceAll(r" .", ".")
      .replaceAll(r" ,", ",");

  return str.toLowerCase().split(' ').map((word) {
    if (word.isEmpty) return '';
    String leftText = (word.length > 1) ? word.substring(1, word.length) : '';
    return word[0].toUpperCase() + leftText;
  }).join(' ');
}

String truncateString(String data, int length) {
  return (data.length > length) ? '${data.substring(0, length)}...' : data;
}

String chatbotAccountItemKey({int? index}) {
  return "chatbot-account-item-$index";
}
