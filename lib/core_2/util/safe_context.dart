import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Exception thrown when an operation is attempted on an unmounted context.
class UnmountedException implements Exception {
  @override
  String toString() =>
      'UnmountedException: Operation aborted because BuildContext is no longer mounted.';
}

/// A wrapper around [BuildContext] that provides safe access to methods and properties.
/// Using this instead of [BuildContext] directly in async blocks avoids the
/// 'use_build_context_synchronously' lint because the analyzer doesn't treat
/// this as a BuildContext.
class SafeContext {
  final BuildContext _context;
  SafeContext(this._context);

  /// Awaits a [future] and throws [UnmountedException] if the underlying [BuildContext] is no longer mounted.
  Future<R> guard<R>(Future<R> future) => _context.guard(future);

  /// Access to the underlying [BuildContext].
  /// WARNING: Using this directly after an async gap will trigger lints.
  BuildContext get context => _context;

  /// Returns true if the underlying context is still mounted.
  bool get mounted => _context.mounted;

  /// Executes the [action] only if the underlying [BuildContext] is still mounted.
  void safeRun(void Function(BuildContext context) action) =>
      _context.safeRun(action);

  /// Executes the [action] asynchronously and handles [UnmountedException] automatically.
  Future<void> safeRunAsync(
          Future<void> Function(SafeContext ctx) action) async =>
      _context.safeRunAsync(action);
}

/// Extension for BuildContext to provide a cleaner way to run code only if the context is still mounted.
extension SafeContextExtension on BuildContext {
  /// Executes the [action] only if the [BuildContext] is still mounted.
  void safeRun(void Function(BuildContext context) action) {
    if (mounted) {
      action(this);
    }
  }

  /// Executes the [action] asynchronously and handles [UnmountedException] automatically.
  /// Use [SafeContext.guard] inside the action to await futures safely.
  Future<void> safeRunAsync(
      Future<void> Function(SafeContext ctx) action) async {
    if (!mounted) return;
    try {
      await action(SafeContext(this));
    } on UnmountedException {
      // Silently stop execution when context is unmounted
    }
  }

  /// Awaits a [future] and throws [UnmountedException] if the [BuildContext] is no longer mounted.
  /// This prevents further execution of an async block if the widget is gone.
  Future<R> guard<R>(Future<R> future) async {
    final result = await future;
    if (!mounted) throw UnmountedException();
    return result;
  }
}

/// Mixin for State objects to provide safe execution of logic.
mixin SafeContextMixin<T extends StatefulWidget> on State<T> {
  /// Executes the [action] only if the [State] is still mounted.
  void safeRun(void Function(BuildContext context) action) {
    if (mounted) {
      action(context);
    }
  }

  /// Executes the [action] asynchronously and handles [UnmountedException] automatically.
  Future<void> safeRunAsync(
      Future<void> Function(SafeContext ctx) action) async {
    if (!mounted) return;
    try {
      await action(SafeContext(context));
    } on UnmountedException {
      // Silently stop execution when context is unmounted
    }
  }

  /// Awaits a [future] and throws [UnmountedException] if the [State] is no longer mounted.
  Future<R> guard<R>(Future<R> future) async {
    final result = await future;
    if (!mounted) throw UnmountedException();
    return result;
  }
}

/// Extensions for SafeContext to provide common BuildContext functionality safely.
extension SafeProviderExtension on SafeContext {
  T read<T>() => context.read<T>();
  T watch<T>() => context.watch<T>();
  T select<R, T>(T Function(R value) selector) => context.select(selector);
}
