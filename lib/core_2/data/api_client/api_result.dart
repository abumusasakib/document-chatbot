import 'package:dio/dio.dart';
import 'package:common/common.dart';
import 'dart:convert';

class ErrorHandler {
  final int? statusCode;
  final dynamic errorBody;

  ErrorHandler({this.statusCode, this.errorBody});
}

class ApiResult<T> {
  T? data;
  ErrorHandler? errorHandler;

  ApiResult({this.data, this.errorHandler});

  T? get getData => data;

  ErrorHandler? get getErrorHandler => errorHandler;

  void setData(T newData) {
    data = newData;
  }

  void setError(dynamic error) {
    // Map DioException cases to either an ErrorHandler (when
    // a HTTP response exists) or throw a Failure for connection/timeouts.
    if (error is DioException) {
      final resp = error.response;
      if (resp != null) {
        // Convert the response body into a readable string  (e.g. 'bad' inside {"message":"bad"}).
        final body = resp.data;
        // Use JSON encoding to preserve nested values (including numbers)
        final encoded = jsonEncode(body);
        errorHandler = ErrorHandler(
          statusCode: resp.statusCode,
          errorBody: encoded,
        );
        return;
      }

      // No HTTP response — map based on DioExceptionType to Failure by throwing
      // so callers (and tests) can assert exceptions for those cases.
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          throw const Failure.serverTimeout();
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          throw const Failure.serverFailed();
        case DioExceptionType.connectionError:
          throw const Failure.noInternet(message: 'No internet connection');
        default:
          throw const Failure.serverFailed();
      }
    }

    // Handle specialized connectivity exceptions thrown by ApiClient pre-check
    if (error.toString().contains('NoInternetException') ||
        error.toString().contains('No internet connection')) {
      throw const Failure.noInternet(message: 'No internet connection');
    }

    // Non-Dio errors: rethrow so upstream can observe them.
    throw error;
  }
}
