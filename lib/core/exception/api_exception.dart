class ApiException implements Exception {
  final int statusCode;
  final String body;

  ApiException({required this.statusCode, required this.body});

  @override
  String toString() => 'ApiException: $statusCode - $body';
}
