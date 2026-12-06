import 'package:dartz/dartz.dart';
import 'package:document_chatbot/core_2/data/repository/repository.dart';
import 'package:common/common.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repository/locale_repository.dart';

/// Persist the selected locale using SharedPreferences.
class SharedPrefsLocaleRepository extends Repository implements LocaleRepository {
  static const _kKey = 'selected_locale';

  final SharedPreferences _prefs;

  SharedPrefsLocaleRepository._(this._prefs);

  static Future<Either<Failure, SharedPrefsLocaleRepository>> create() async {
    return Repository.catcher(() async {
      final prefs = await SharedPreferences.getInstance();
      return Right(SharedPrefsLocaleRepository._(prefs));
    });
  }

  @override
  Locale getLocale() {
    final raw = _prefs.getString(_kKey);
    if (raw == null || raw.isEmpty) return const Locale('en');
    final parts = raw.split('_');
    if (parts.length == 1) return Locale(parts[0]);
    return Locale(parts[0], parts[1]);
  }

  @override
  Future<Either<Failure, void>> saveLocale(Locale locale) async {
    return runThroughFailureCatcher(() async {
      final s = locale.countryCode == null
          ? locale.languageCode
          : '${locale.languageCode}_${locale.countryCode}';
      await _prefs.setString(_kKey, s);
      return const Right(null);
    });
  }
}
