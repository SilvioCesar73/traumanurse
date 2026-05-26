import 'dart:convert';

import 'package:flutter/services.dart';

import 'language_code.dart';

String t(String key) => AppTexts.instance.get(key);

class AppTexts {
  AppTexts._();

  static final AppTexts instance = AppTexts._();

  final Map<LanguageCode, Map<String, String>> _texts = {};
  LanguageCode _activeLanguage = LanguageCode.pt;
  LanguageCode? _temporaryLanguage;

  Future<void> loadAll({LanguageCode activeLanguage = LanguageCode.pt}) async {
    for (final language in LanguageCode.values) {
      final raw = await rootBundle.loadString('assets/i18n/interface_${language.assetSuffix}.json');
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      _texts[language] = decoded.map((key, value) => MapEntry(key, value.toString()));
    }
    _activeLanguage = activeLanguage;
  }

  void setActiveLanguage(LanguageCode language) {
    _activeLanguage = language;
  }

  String get(String key) {
    final language = _temporaryLanguage ?? _activeLanguage;
    return getFor(language, key);
  }

  String getFor(LanguageCode language, String key) {
    return _texts[language]?[key] ?? _texts[LanguageCode.pt]?[key] ?? key;
  }

  Future<T> runWithLanguageCode<T>(String? languageCode, Future<T> Function() action) async {
    final previous = _temporaryLanguage;
    _temporaryLanguage = LanguageCodeExtension.fromString(languageCode);
    try {
      return await action();
    } finally {
      _temporaryLanguage = previous;
    }
  }
}
