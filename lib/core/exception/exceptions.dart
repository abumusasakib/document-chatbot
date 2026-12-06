class NoInternetException implements Exception {
  @override
  String toString() => 'No internet connection';
}

class UserLockedException implements Exception {
  @override
  String toString() => 'User is locked';
}

class TokenRefreshingFailureException implements Exception {
  @override
  String toString() => 'Token refreshing failure';
}

class LocalModelNotInitializedException implements Exception {
  final String message;
  LocalModelNotInitializedException([this.message = 'Local model is not initialized']);
  @override
  String toString() => message;
}

class LocalModelExecutionException implements Exception {
  final String message;
  LocalModelExecutionException(this.message);
  @override
  String toString() => message;
}
