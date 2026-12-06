import 'dart:developer';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'package:document_chatbot/core/exception/no_internet_exception_thrower.dart';
import 'package:common/common.dart';

/// API client that uses the configurable base URL from APIConfig.
class ApiClient {
  final APIConfig config;
  final http.Client httpClient;

  ApiClient({APIConfig? config, http.Client? client})
    : config = config ?? APIConfig(),
      httpClient = client ?? http.Client();

  /// Returns the full URL for an endpoint path
  String url(String path) => path;

  /// GET request with headers and query params
  Future<http.Response> get(
    String path, {
    Map<String, String>? headers,
    Map<String, String>? params,
  }) async {
    final uri = Uri.parse(url(path)).replace(queryParameters: params);
    log('ApiClient.get: GET $uri headers=$headers', name: 'ApiClient');
    // Pre-check connectivity if a NoInternetExceptionThrower is available
    try {
      if (Dependency.sl.isRegistered<NoInternetExceptionThrower>()) {
        await Dependency.sl.get<NoInternetExceptionThrower>().ensureConnected();
      }
    } catch (e) {
      log('ApiClient.get: connectivity check failed: $e', name: 'ApiClient');
      rethrow;
    }

    try {
      // Log the final headers actually sent with the request.
      log('ApiClient.get: sending headers=$headers', name: 'ApiClient');
      final resp = await httpClient.get(uri, headers: headers);
      log(
        'ApiClient.get: response ${resp.statusCode} for $uri',
        name: 'ApiClient',
      );
      return resp;
    } catch (e, s) {
      log(
        'ApiClient.get: error for $uri: $e',
        name: 'ApiClient',
        error: e,
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// Example POST request with headers and body
  Future<http.Response> post(
    String path, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    final uri = Uri.parse(url(path));
    // Pre-check connectivity if a NoInternetExceptionThrower is available
    try {
      if (Dependency.sl.isRegistered<NoInternetExceptionThrower>()) {
        await Dependency.sl.get<NoInternetExceptionThrower>().ensureConnected();
      }
    } catch (e) {
      log('ApiClient.post: connectivity check failed: $e', name: 'ApiClient');
      rethrow;
    }
    return httpClient.post(uri, headers: headers, body: body);
  }

  /// Sends a streamed GET request, useful for large file downloads.
  Future<http.StreamedResponse> sendStreamed(
    String path, {
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse(url(path));
    try {
      if (Dependency.sl.isRegistered<NoInternetExceptionThrower>()) {
        await Dependency.sl.get<NoInternetExceptionThrower>().ensureConnected();
      }
    } catch (e) {
      log('ApiClient.sendStreamed: connectivity check failed: $e', name: 'ApiClient');
      rethrow;
    }
    final request = http.Request('GET', uri);
    if (headers != null) {
      request.headers.addAll(headers);
    }
    return httpClient.send(request);
  }
}
