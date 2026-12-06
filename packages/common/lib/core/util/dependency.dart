import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';

/// Non-widget alert interface used for matching in tests and by services.
abstract class AppAlert {
  String get title;
  String get message;
}

/// Alert service interface tests expect and mock.
abstract class AlertServiceSystemBackInterceptionAwareImpl {
  Future<T?> showAlert<T>(BuildContext context, AppAlert alert);
}

class AlertService {
  void showAlert(String title, String message) {}
}

final alertService = AlertService();

/// Dependency and alert service locator used across the app/tests.
class Dependency {
  /// The global alert service instance used by some parts of the app/tests.
  static AlertServiceSystemBackInterceptionAwareImpl? alertService;

  /// service locator style getter: `Dependency.sl`
  static Dependency get sl => _instance;
  static final Dependency _instance = Dependency._();

  Dependency._();

  GetIt get getIt => GetIt.instance;

  bool isRegistered<T extends Object>() => GetIt.instance.isRegistered<T>();

  void registerSingleton<T extends Object>(T instance) {
    GetIt.instance.registerSingleton<T>(instance);
  }

  void registerLazySingleton<T extends Object>(T Function() builder) {
    GetIt.instance.registerLazySingleton<T>(builder);
  }

  void registerFactory<T extends Object>(T Function() builder) {
    GetIt.instance.registerFactory<T>(builder);
  }

  void unregister<T extends Object>() {
    GetIt.instance.unregister<T>();
  }

  T get<T extends Object>() {
    return GetIt.instance.get<T>();
  }

  /// Resets the service locator, useful for testing.
  Future<void> reset() async {
    await GetIt.instance.reset();
  }
}

AlertServiceSystemBackInterceptionAwareImpl get alertServiceInstance {
  // Prefer a service registered in the service locator when present so
  // tests can register mocks with `Dependency.sl.registerSingleton<T>()`.
  if (Dependency.sl
      .isRegistered<AlertServiceSystemBackInterceptionAwareImpl>()) {
    return Dependency.sl.get<AlertServiceSystemBackInterceptionAwareImpl>();
  }
  return Dependency.alertService!;
}
