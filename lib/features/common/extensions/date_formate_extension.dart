import 'package:datepicker_dropdown/list_of_months_ln.dart';

// String extension to parse ISO-like dates and format them as
// 'MMM dd, yyyy' (e.g., 'Sep 15, 2023'). This centralizes parsing logic
// so features can call `someIsoDateString.asFormattedDate()`.

/*
Accepted ISO variants (the extension aims to accept these):
 - Date-only: 'YYYY-MM-DD' (e.g., '2025-02-28')
 - Datetime with 'T' separator and UTC 'Z' (e.g., '2025-02-28T12:34:56Z')
 - Datetime with timezone offsets using colon (e.g., '+05:30' or '-08:00')
 - Datetime with timezone offsets without colon (e.g., '+0530')
 - Hour-only offsets (e.g., '+05') — accepted by Dart's `DateTime.tryParse`
 - Fractional seconds (e.g., '.789') and microsecond precision ('.000000')

Rejected or considered invalid (extension returns empty string):
 - Leading whitespace before an ISO date (e.g., ' 2025-02-28')
 - Non-ISO formats (e.g., '15 Sep 2023')
 - Non-zero-padded month/day in the ISO prefix (e.g., '2025-2-3')
 - Leap-second-like timestamps (e.g., '2016-12-31T23:59:60Z')
 - Lowercase 't'/'z' variants (e.g., '2025-02-28t12:34:56z') — rejected for consistency
 - Overflowed/normalized dates where parsing yields a different y/m/d (e.g., '2025-02-30')

Notes:
 - The extension first enforces a strict ISO prefix using a regex (YYYY-MM-DD).
 - It then relies on `DateTime.tryParse` for full parsing and rejects dates
   where the parsed `DateTime` normalizes the values (overflowed dates).
 - The goal is to remain conservative: accept common and unambiguous ISO
   variants while rejecting inputs that may be ambiguous or incorrectly
   formatted in user data.
*/
extension DateFormateExtension on String {
  /// Attempt to parse this string as a strict ISO date (yyyy-mm-dd...) and
  /// return a formatted date like 'Sep 15, 2023'. Returns an empty string on
  /// parse failure so callers can decide how to present missing values.
  String asFormattedDate() {
    if (isEmpty) return '';

    final isoPrefix = RegExp(r'^(\d{4})-(\d{2})-(\d{2})');
    final m = isoPrefix.firstMatch(this);
    if (m == null) return '';

    final dt = DateTime.tryParse(this);
    if (dt == null) return '';

    // Reject normalized/overflowed dates, e.g. '2025-02-30' -> '2025-03-02'
    if (dt.year.toString() != m.group(1) ||
        dt.month.toString().padLeft(2, '0') != m.group(2) ||
        dt.day.toString().padLeft(2, '0') != m.group(3)) {
      return '';
    }

    return dt.toDDMMMYYYY();
  }
}

String formatYMD(DateTime? d) {
  if (d == null) return '';
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$y-$m-$day';
}

extension DateTimeFormatting on DateTime {
  String toDDMMMYYYY() {
    final month = listMonthsEnAbbv[this.month - 1]['value'] as String;
    // Format as 'MMM dd, yyyy' (e.g. 'Sep 15, 2023')
    return '$month ${day.toString().padLeft(2, '0')}, $year';
  }
}
