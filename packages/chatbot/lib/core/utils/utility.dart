import 'dart:io';

import 'package:chatbot/presentation/widgets/input_container/record_hint_widget.dart';
import 'package:flutter/material.dart';

void showRecordHintSnackbar(
    BuildContext context, String hintText, TextStyle recordHintTextStyle) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context)
      .showSnackBar(snackbar(hintText, recordHintTextStyle));
}

SnackBar snackbar(String hintText, TextStyle recordHintTextStyle) => SnackBar(
      margin: const EdgeInsets.only(bottom: 66),
      padding: const EdgeInsets.all(0),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      duration: const Duration(seconds: 3),
      elevation: 0,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RecordHintWidget(
            hintText: hintText,
            recordHintTextStyle: recordHintTextStyle,
          ),
        ],
      ),
    );

String getName(String? path) => path!.split('/').last;
Future<int> getFileSize(String? path) async => await File(path!).length();
int dateCreated() => DateTime.now().millisecondsSinceEpoch;
