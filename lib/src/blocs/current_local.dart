import 'package:flutter/widgets.dart';
import 'package:document_chatbot/features/common/domain/usecase/locale_usecase.dart';

/// CurrentLocal implementation. Construct this with named usecases and read the `local` getter.
class CurrentLocal extends ChangeNotifier {
  final SaveLocaleUsecase usecaseSaveLocale;
  final GetSavedLocaleUsecase usecaseGetSavedLocale;

  CurrentLocal({
    required this.usecaseSaveLocale,
    required this.usecaseGetSavedLocale,
  });

  Locale get local => usecaseGetSavedLocale.call();

  /// Persist and notify listeners when locale changes.
  Future<void> setLocale(Locale locale) async {
    try {
      await usecaseSaveLocale.call(locale);
    } catch (_) {}
    notifyListeners();
  }
}
