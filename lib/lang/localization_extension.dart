import 'package:flutter/widgets.dart';
import 'package:document_chatbot/l10n/app_localizations.dart';
import 'package:document_chatbot/l10n/app_localizations_en.dart';
import 'package:document_chatbot/l10n/old_app_localizations.dart';

extension LocalizationX on BuildContext {
  /// Provide `context.tr.xxx` syntax used across the codebase by returning
  /// an `AppLocalizations` instance. If localization delegates are not
  /// installed in a test, fall back to English strings.
  AppLocalizations get tr => AppLocalizations.of(this) ?? AppLocalizationsEn();

  String oldTr(String? key) {
    final oldLoc = OldAppLocalizations.of(this);
    if (oldLoc == null) {
      return key ?? '';
    }
    final result = oldLoc.translate(key);
    return result;
  }
}
