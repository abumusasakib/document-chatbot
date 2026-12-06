import 'package:flutter/widgets.dart';

class OldAppLocalizations {
  const OldAppLocalizations();

  String get okay => 'Okay';

  static OldAppLocalizations? of(BuildContext context) {
    return Localizations.of<OldAppLocalizations>(context, OldAppLocalizations);
  }

  String translate(String? key) => key ?? '';

  static const LocalizationsDelegate<OldAppLocalizations> delegate =
      _OldAppLocalizationsDelegate();
}

class _OldAppLocalizationsDelegate
    extends LocalizationsDelegate<OldAppLocalizations> {
  const _OldAppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<OldAppLocalizations> load(Locale locale) async =>
      const OldAppLocalizations();

  @override
  bool shouldReload(LocalizationsDelegate<OldAppLocalizations> old) => false;
}
