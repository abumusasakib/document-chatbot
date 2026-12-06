import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:dio/dio.dart';
import 'package:document_chatbot/core/exception/api_exception.dart';
import 'package:document_chatbot/core/exception/exceptions.dart';

import 'package:document_chatbot/core_2/data/model/failure_model.dart';

abstract class Repository {
  const Repository();

  Future<Either<Failure, TRight>> runThroughFailureCatcher<TRight>(
    Future<Either<Failure, TRight>> Function() f,
  ) async {
    return catcher(f);
  }

  static Failure mapExceptionToFailure(Object e) {
    if (e is Failure) return e;
    if (e is ApiException) {
      final failureModel = FailureModel.fromMap(e.body);
      return Failure.serverFailed(message: failureModel.message);
    }
    if (e is UserLockedException) return const Failure.unHandled();
    if (e is TokenRefreshingFailureException) return const Failure.unHandled();
    if (e is NoInternetException) return const Failure.noInternet(message: 'No internet connection');
    if (e is DioException) {
      final failureModel = e.response != null
          ? FailureModel.fromMap(e.response?.data)
          : FailureModel(message: e.message);

      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          return Failure.serverTimeout(message: failureModel.message);
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return Failure.serverFailed(message: failureModel.message);
        case DioExceptionType.connectionError:
          return Failure.noInternet(message: failureModel.message ?? 'No internet connection');
        default:
          return Failure.serverFailed(message: failureModel.message);
      }
    }
    final errorStr = e.toString();
    if (errorStr.contains('NoInternetException') ||
        errorStr.contains('No internet connection')) {
      return const Failure.noInternet(message: 'No internet connection');
    }
    if (e is LocalModelNotInitializedException) {
      return Failure.unHandled(message: e.message);
    }
    if (e is LocalModelExecutionException) {
      return Failure.unHandled(message: e.message);
    }
    // Propagate the specific message if it's a StateError, otherwise default to e.toString()
    return Failure.unHandled(
      message: e is StateError ? e.message : errorStr,
    );
  }

  static Future<Either<Failure, TRight>> catcher<TRight>(
    Future<Either<Failure, TRight>> Function() f,
  ) async {
    try {
      final right = await f();
      return right;
    } catch (e, stack) {
      log('Exception caught in catcher: $e', name: 'Repository');
      log(stack.toString(), name: 'Repository');
      return Left(mapExceptionToFailure(e));
    }
  }

  static Stream<T> streamCatcher<T>(
    Stream<T> Function() f,
  ) async* {
    try {
      yield* f();
    } catch (e, stack) {
      log('Exception caught in streamCatcher: $e', name: 'Repository');
      log(stack.toString(), name: 'Repository');
      throw mapExceptionToFailure(e);
    }
  }
}

