import 'dart:developer';

import 'package:flutter/foundation.dart';

/// Environment indicator used across the app.
enum Environment { dev, prod }

/// Shared application-scoped ChangeNotifier used to expose small pieces of
/// shared state across features in a lightweight way.
class SharedBloc extends ChangeNotifier {
  Environment _environment = Environment.dev;

  Environment get environment => _environment;

  void clearSession() {
    log('SharedBloc.clearSession', name: 'SharedBloc');
    notifyListeners();
  }

  void setEnvironment(Environment env) {
    _environment = env;
    notifyListeners();
  }
}
