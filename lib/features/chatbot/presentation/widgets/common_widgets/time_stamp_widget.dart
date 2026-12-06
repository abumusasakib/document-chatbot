import 'package:flutter/material.dart';

class TimeStampWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  const TimeStampWidget({super.key, required this.padding});

  @override
  Widget build(BuildContext context) {
    var time = DateTime.now();
    var minute = '';
    if (time.minute < 10) {
      minute = "0${time.minute}";
    } else {
      minute = time.minute.toString();
    }
    return Padding(
      padding: padding,
      child: Text(
        "${time.hour.toString()}:$minute",
        style: const TextStyle(
          color: Color.fromRGBO(79, 79, 79, 1),
          fontSize: 10,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
