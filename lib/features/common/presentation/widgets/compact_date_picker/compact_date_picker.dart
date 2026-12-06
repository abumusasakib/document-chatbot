import 'package:flutter/material.dart';
import 'package:datepicker_dropdown/datepicker_dropdown.dart';
import 'package:datepicker_dropdown/order_format.dart';

/// Show a compact custom calendar dialog that returns the selected date or
/// null if the user cancels. Uses [DropdownDatePicker] inside a small
/// Dialog to allow selecting day, month, and year through dropdowns.
Future<DateTime?> showCompactCalendar(
  BuildContext context,
  DateTime initial,
  DateTime first,
  DateTime last,
) async {
  return showDialog<DateTime>(
    context: context,
    builder: (ctx) {
      return _DropdownDatePickerDialog(
        initialDate: initial,
        firstDate: first,
        lastDate: last,
      );
    },
  );
}

class _DropdownDatePickerDialog extends StatefulWidget {
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const _DropdownDatePickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  @override
  State<_DropdownDatePickerDialog> createState() => _DropdownDatePickerDialogState();
}

class _DropdownDatePickerDialogState extends State<_DropdownDatePickerDialog> {
  int? _day;
  int? _month;
  int? _year;

  @override
  void initState() {
    super.initState();
    _day = widget.initialDate.day;
    _month = widget.initialDate.month;
    _year = widget.initialDate.year;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(24.0),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Date',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            DropdownDatePicker(
              startYear: widget.firstDate.year,
              endYear: widget.lastDate.year,
              selectedDay: _day,
              selectedMonth: _month,
              selectedYear: _year,
              dateFormatOrder: OrderFormat.dmy,
              inputDecoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
              onChangedDay: (value) {
                if (value != null) {
                  setState(() {
                    _day = int.tryParse(value);
                  });
                }
              },
              onChangedMonth: (value) {
                if (value != null) {
                  setState(() {
                    _month = int.tryParse(value);
                  });
                }
              },
              onChangedYear: (value) {
                if (value != null) {
                  setState(() {
                    _year = int.tryParse(value);
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_day != null && _month != null && _year != null) {
                      final date = DateTime(_year!, _month!, _day!);
                      Navigator.of(context).pop(date);
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
