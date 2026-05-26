enum LanguageCode {
  pt,
  en,
  es,
}

extension LanguageCodeExtension on LanguageCode {
  String get assetSuffix => name;

  String get nativeLabel {
    switch (this) {
      case LanguageCode.pt:
        return 'Português';
      case LanguageCode.en:
        return 'English';
      case LanguageCode.es:
        return 'Español';
    }
  }

  static LanguageCode fromString(String? value) {
    switch (value) {
      case 'en':
        return LanguageCode.en;
      case 'es':
        return LanguageCode.es;
      case 'pt':
      default:
        return LanguageCode.pt;
    }
  }
}
