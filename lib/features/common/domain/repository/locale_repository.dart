import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:flutter/widgets.dart';

/// Implementations persists and return a stored locale.
abstract class LocaleRepository {
  Locale getLocale();

  /// Persist the provided locale for future runs.
  Future<Either<Failure, void>> saveLocale(Locale locale);
}

class InMemoryLocaleRepository implements LocaleRepository {
  Locale _locale;
  InMemoryLocaleRepository(this._locale);

  @override
  Locale getLocale() => _locale;

  @override
  Future<Either<Failure, void>> saveLocale(Locale locale) async {
    _locale = locale;
    return const Right(null);
  }
}
