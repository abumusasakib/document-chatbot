import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Navigate to a route path (e.g., '/disputes'). Tries to use `GoRouter`
  /// when available in the navigator's context, otherwise falls back to
  /// `Navigator.pushNamed` using the navigator key's current state.
  Future<void> navigateTo(String route) async {
    final ctx = navigatorKey.currentContext;
    if (ctx != null) {
      final router = GoRouter.maybeOf(ctx);
      if (router != null) {
        router.go(route);
        return;
      }
      navigatorKey.currentState?.pushNamed(route);
    }
  }

  /// Pop the current route.
  void pop() {
    if (navigatorKey.currentState?.canPop() ?? false) {
      navigatorKey.currentState?.pop();
    }
  }

  void clearNavigatorStack() {
    navigateTo('/login');
  }
}
