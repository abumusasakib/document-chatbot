import 'dart:developer';
import 'package:document_chatbot/core_2/config/app_config.dart';

class SafeRunner {
  /// Runs an asynchronous function and returns its result.
  /// If it throws, returns null or a fallback value.
  static Future<T?> runSafe<T>(Future<T> Function() f, {T? fallback}) async {
    try {
      return await f();
    } catch (e, s) {
      if (!AppConfig.instance.buildConfig.isRelease) {
        log(
          'SafeRunner.runSafe: error: $e',
          name: 'SafeRunner',
          error: e,
          stackTrace: s,
        );
      }
      return fallback;
    }
  }

  /// Runs a synchronous function and returns its result.
  static T? runSafeSync<T>(T Function() f, {T? fallback}) {
    try {
      return f();
    } catch (e, s) {
      if (!AppConfig.instance.buildConfig.isRelease) {
        log(
          'SafeRunner.runSafeSync: error: $e',
          name: 'SafeRunner',
          error: e,
          stackTrace: s,
        );
      }
      return fallback;
    }
  }
}
