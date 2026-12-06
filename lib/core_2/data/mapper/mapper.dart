import 'dart:developer';
import 'package:common/common.dart';

abstract class Mapper<TFrom, TTo> {
  const Mapper();
  TTo map(TFrom tFrom);
}

abstract class MapperImpl<TFrom, TTo> implements Mapper<TFrom, TTo> {
  const MapperImpl();

  TTo runThroughExceptionCatcher(TTo Function() f) {
    try {
      return f();
    } catch (e, stackTrace) {
      if (e is Failure) {
        rethrow;
      }
      log(e.toString());
      log(stackTrace.toString(), name: 'runThroughExceptionCatcher');
      throw const Failure.parsing();
    }
  }
}
