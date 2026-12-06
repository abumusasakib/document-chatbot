import 'package:flutter/widgets.dart';
import '../repository/locale_repository.dart';

class GetSavedLocaleUsecase {
  final LocaleRepository repository;
  GetSavedLocaleUsecase({
    LocaleRepository? repository,
    LocaleRepository? localeRepository,
  }) : assert(repository != null || localeRepository != null),
       repository = repository ?? localeRepository!;

  Locale call() => repository.getLocale();
}

class GetSavedLocaleUsease extends GetSavedLocaleUsecase {
  GetSavedLocaleUsease({
    LocaleRepository? repository,
    LocaleRepository? localeRepository,
  }) : super(repository: repository ?? localeRepository!);
}

class SaveLocaleUsecase {
  final LocaleRepository repository;
  SaveLocaleUsecase({
    LocaleRepository? repository,
    LocaleRepository? localeRepository,
  }) : repository =
           repository ??
           localeRepository ??
           InMemoryLocaleRepository(const Locale('en'));

  Future<void> call(Locale locale) async {
    try {
      await repository.saveLocale(locale);
    } catch (_) {
      // Swallow errors in the save path so UI remains responsive
      // even when persistence fails.
    }
  }
}
