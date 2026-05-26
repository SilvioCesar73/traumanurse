import '../i18n/language_controller.dart';

class ClinicalAssetResolver {
  static String diagnosticosPath({String? languageCode}) {
    final code = languageCode ?? LanguageController.instance.activeCode;
    return 'assets/data/$code/Diagnosticos_Completos.json';
  }

  static String sinaisSintomasPath({String? languageCode}) {
    final code = languageCode ?? LanguageController.instance.activeCode;
    return 'assets/data/$code/sinais_sintomas_tce.json';
  }
}
