import 'package:flutter/widgets.dart';
import 'package:dartz/dartz.dart';
import 'package:common/common.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:document_chatbot/features/common/domain/repository/locale_repository.dart';
import 'package:document_chatbot/features/common/domain/usecase/locale_usecase.dart';

@module
abstract class CommonModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  LocaleRepository localeRepository(SharedPreferences prefs) {
    return SharedPrefsLocaleRepositoryWrapper(prefs);
  }

  @lazySingleton
  GetSavedLocaleUsecase getSavedLocaleUsecase(LocaleRepository repository) =>
      GetSavedLocaleUsecase(repository: repository);

  @lazySingleton
  SaveLocaleUsecase saveLocaleUsecase(LocaleRepository repository) =>
      SaveLocaleUsecase(repository: repository);
}

class SharedPrefsLocaleRepositoryWrapper implements LocaleRepository {
  final SharedPreferences _prefs;
  SharedPrefsLocaleRepositoryWrapper(this._prefs);

  @override
  Locale getLocale() {
    final raw = _prefs.getString('selected_locale');
    if (raw == null || raw.isEmpty) return const Locale('en');
    final parts = raw.split('_');
    if (parts.length == 1) return Locale(parts[0]);
    return Locale(parts[0], parts[1]);
  }

  @override
  Future<Either<Failure, void>> saveLocale(Locale locale) async {
    final s = locale.countryCode == null
        ? locale.languageCode
        : '${locale.languageCode}_${locale.countryCode}';
    await _prefs.setString('selected_locale', s);
    return const Right(null);
  }
}
