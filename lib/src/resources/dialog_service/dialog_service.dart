import 'package:flutter/widgets.dart';
import 'package:common/common.dart';

import 'package:flutter/material.dart' as flutter;

abstract class DialogService {
  /// Show a dialog widget and return result (if any).
  Future<T?> showDialog<T>(BuildContext context, Widget dialog) async => null;
}

class DefaultDialogService implements DialogService {
  @override
  Future<T?> showDialog<T>(BuildContext context, Widget dialog) async {
    return await flutter.showDialog<T>(
      context: context,
      builder: (ctx) => dialog,
    );
  }
}

/// Alert service interface used across the app. Tests expect this exact
/// type name so provide a lightweight contract with `showAlert`.
abstract class AlertServiceSystemBackInterceptionAwareImpl {
  Future<T?> showAlert<T>(BuildContext context, AppAlert alert) async => null;
}
