import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_texts.dart';
import 'language_code.dart';

class LanguageController extends ChangeNotifier {
  LanguageController._();

  static final LanguageController instance = LanguageController._();
  static const String _storageKey = 'trauma_nurse_language_code';

  LanguageCode _activeLanguage = LanguageCode.pt;

  LanguageCode get activeLanguage => _activeLanguage;
  String get activeCode => _activeLanguage.name;

  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _activeLanguage = LanguageCodeExtension.fromString(prefs.getString(_storageKey));
    AppTexts.instance.setActiveLanguage(_activeLanguage);
  }

  Future<void> setLanguage(LanguageCode language, {bool notify = true}) async {
    _activeLanguage = language;
    AppTexts.instance.setActiveLanguage(language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, language.name);
    if (notify) notifyListeners();
  }
}
