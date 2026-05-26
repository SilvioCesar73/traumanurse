import '../models/avaliacao.dart';

import '../i18n/app_texts.dart';
class GcsResult {
  final int? gcs;
  final int? gcsp;
  final bool hasUntestableEssentialComponent;
  final bool hasUntestablePupillaryComponent;

  GcsResult({
    required this.gcs,
    required this.gcsp,
    required this.hasUntestableEssentialComponent,
    required this.hasUntestablePupillaryComponent,
  });

  bool get isGcsCalculable => gcs != null;
  bool get isGcspCalculable => gcs != null && gcsp != null;

  String get gcsDisplay => gcs?.toString() ?? 'NT';
  String get gcspDisplay => gcsp?.toString() ?? 'NT';

  String? get interpretation {
    if (gcs == null) return null;
    if (gcs! <= 8) return t('UI_0199');
    if (gcs! <= 12) return t('UI_0200');
    return t('UI_0201');
  }
}

class GcsService {
  static int untestableScoreLegacy = 0;
  static int untestablePupillaryScore = -9;

  static bool isEssentialComponentUntestable(int? value) {
    return value == null || value == untestableScoreLegacy;
  }

  static bool isPupillaryUntestable(int? value) {
    return value == null || value == untestablePupillaryScore;
  }

  static String componentDisplay(int? value) {
    return isEssentialComponentUntestable(value) ? 'NT' : value.toString();
  }

  static String pupillaryDisplay(int? value) {
    return isPupillaryUntestable(value) ? 'NT' : value.toString();
  }

  static GcsResult calculate(Avaliacao avaliacao) {
    final hasEssentialNt = isEssentialComponentUntestable(avaliacao.ocular) ||
        isEssentialComponentUntestable(avaliacao.verbal) ||
        isEssentialComponentUntestable(avaliacao.motora);

    final int? gcs = hasEssentialNt
        ? null
        : avaliacao.ocular! + avaliacao.verbal! + avaliacao.motora!;

    final hasPupillaryNt = isPupillaryUntestable(avaliacao.pupilar);
    final int? gcsp = gcs == null || hasPupillaryNt
        ? null
        : (gcs + avaliacao.pupilar!).clamp(1, 15).toInt();

    return GcsResult(
      gcs: gcs,
      gcsp: gcsp,
      hasUntestableEssentialComponent: hasEssentialNt,
      hasUntestablePupillaryComponent: hasPupillaryNt,
    );
  }
}
