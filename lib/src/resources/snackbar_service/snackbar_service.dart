import 'package:flutter/material.dart';

abstract class SnackbarService {
  void showSnackbar(
    BuildContext context,
    String message, {
    Color? backgroundColor,
  });
}

class DefaultSnackbarService implements SnackbarService {
  @override
  void showSnackbar(
    BuildContext context,
    String message, {
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: backgroundColor),
    );
  }
}
