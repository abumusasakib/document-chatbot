import 'package:flutter/material.dart';
import 'package:common/common.dart';

/// General alert widget that also implements `AppAlert` so it can be
/// passed to services and recognized by tests that match on `AppAlert`.
class GeneralAlert extends StatelessWidget implements AppAlert {
  @override
  final String title;
  @override
  final String message;

  const GeneralAlert({super.key, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    // Render as a proper AlertDialog so callers that pass this widget to
    // `showDialog` get a consistent Material dialog UI with localization
    // support and an OK action that dismisses the dialog.
    return AlertDialog(
      title: Text(title, style: Theme.of(context).textTheme.titleLarge),
      content: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 100),
        child: SingleChildScrollView(
          child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    );
  }
}

/// Show alert helper used by alert services and tests.
///
/// If `dialog` is provided, it will be shown using `showDialog` (this allows
/// callers to present custom dialogs like `APIConfigDialog`). Otherwise a
/// simple `AlertDialog` showing `title` and `message` is presented.
void showAlertWidget(
  BuildContext context,
  String title,
  String message, {
  Widget? dialog,
}) {
  if (dialog != null) {
    showDialog<void>(context: context, builder: (ctx) => dialog);
    return;
  }

  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// A tiny default implementation used by the app when tests don't override the
/// alert service via `Dependency.sl.registerSingleton`.
class DefaultAlertService
    implements AlertServiceSystemBackInterceptionAwareImpl {
  @override
  Future<T?> showAlert<T>(BuildContext context, AppAlert alert) async {
    // Use the shared showAlertWidget helper to present the dialog
    // If the alert is itself a Widget (many AppAlert implementations are),
    // pass it as the dialog to be shown. Otherwise present a simple
    // AlertDialog using the title/message.
    final Widget? dialog = alert is Widget ? alert as Widget : null;
    showAlertWidget(context, alert.title, alert.message, dialog: dialog);
    return null;
  }
}
