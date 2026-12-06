import 'dart:math';

/// Provides headers for API requests
class HeaderProvider {
  /// Allows HeaderProvider to be used as a callable (function).
  Map<String, String> call() => getHeaders();

  static Map<String, String> getHeaders({String? token}) {
    final headers = {
      'Request-Id': _generateUuid(),
      'Request-Time': DateTime.now().toUtc().toIso8601String(),
      'Request-Timeout-In-Seconds': '30',
      'Trace-Id': _generateUuid(),
    };
    // Only include an Authorization header when an explicit token is
    // provided. Callers that rely on DI (Authorizer) should merge their
    // headers before/after calling this helper so we don't accidentally
    // overwrite a valid Authorization header.
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  static String _generateUuid() {
    // Generates a pseudo-random UUID-like string for request/trace IDs.
    // Generate 8 hex chars
    // by concatenating two 16-bit random values which is safe across
    // platforms and produces the same visual format.
    final rand = Random();
    String eightHex() =>
        rand.nextInt(1 << 16).toRadixString(16).padLeft(4, '0') +
        rand.nextInt(1 << 16).toRadixString(16).padLeft(4, '0');
    return List.generate(4, (_) => eightHex()).join('-');
  }
}
