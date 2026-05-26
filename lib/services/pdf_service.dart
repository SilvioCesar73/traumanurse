import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/avaliacao.dart';
import '../models_hive/paciente_completo.dart';
import 'gcs_service.dart';

import '../i18n/app_texts.dart';
class PdfService {
  static Future<void> gerarPdf(Avaliacao avaliacao) async {
    return AppTexts.instance.runWithLanguageCode(avaliacao.languageCode, () async {
    final fonts = await _loadFonts();
    final doc = pw.Document();
    _addEvaluationPage(doc, avaliacao, fonts: fonts);

    await Printing.layoutPdf(
      onLayout: (format) async => doc.save(),
    );
    });
  }

  static Future<void> gerarPdfPaciente(
    PacienteCompleto paciente, {
    List<DiagnosticoCompleto>? planoOverride,
  }) async {
    return AppTexts.instance.runWithLanguageCode(paciente.languageCode, () async {
    final fonts = await _loadFonts();
    final doc = pw.Document();
    _addEvaluationPage(
      doc,
      paciente.avaliacao,
      fonts: fonts,
      plano: planoOverride ?? paciente.planoDeCuidados,
    );

    await Printing.layoutPdf(
      onLayout: (format) async => doc.save(),
    );
    });
  }

  static Future<void> gerarPdfEmLote(List<Avaliacao> avaliacoes) async {
    final fonts = await _loadFonts();
    final doc = pw.Document();

    for (final avaliacao in avaliacoes) {
      _addEvaluationPage(doc, avaliacao, fonts: fonts);
    }

    await Printing.layoutPdf(
      onLayout: (format) async => doc.save(),
    );
  }

  static Future<_PdfFonts> _loadFonts() async {
    try {
      return _PdfFonts(
        regular: await PdfGoogleFonts.notoSansRegular(),
        bold: await PdfGoogleFonts.notoSansBold(),
        italic: await PdfGoogleFonts.notoSansItalic(),
      );
    } catch (_) {
      return _PdfFonts(
        regular: pw.Font.helvetica(),
        bold: pw.Font.helveticaBold(),
        italic: pw.Font.helveticaOblique(),
      );
    }
  }

  static void _addEvaluationPage(
    pw.Document doc,
    Avaliacao avaliacao, {
    required _PdfFonts fonts,
    List<DiagnosticoCompleto> plano = const [],
  }) {
    final result = GcsService.calculate(avaliacao);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.fromLTRB(32, 32, 32, 36),
        theme: pw.ThemeData.withFont(
          base: fonts.regular,
          bold: fonts.bold,
          italic: fonts.italic,
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: pw.EdgeInsets.only(top: 8),
          child: pw.Text(
            t('UI_PDF_PAGE_OF').replaceAll('{page}', context.pageNumber.toString()).replaceAll('{total}', context.pagesCount.toString()),
            style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
        ),
        build: (context) => [
          _documentHeader(),
          pw.SizedBox(height: 14),
          _section(
            title: t('UI_0202'),
            children: [
              _field(t('UI_0042'), avaliacao.identificador),
              _field(
                t('UI_0153'),
                avaliacao.identificadorSecundario ?? t('UI_0154'),
              ),
              _field(t('UI_PDF_DATE'), avaliacao.data),
              _field(t('UI_PDF_TIME'), avaliacao.hora),
            ],
          ),
          pw.SizedBox(height: 10),
          _section(
            title: t('UI_0203'),
            children: [
              _field(t('UI_0155'), GcsService.componentDisplay(avaliacao.ocular)),
              _field(t('UI_0156'), GcsService.componentDisplay(avaliacao.verbal)),
              _field(t('UI_0157'), GcsService.componentDisplay(avaliacao.motora)),
              _field(t('UI_0158'), GcsService.pupillaryDisplay(avaliacao.pupilar)),
            ],
          ),
          pw.SizedBox(height: 10),
          _section(
            title: t('UI_0204'),
            children: [
              _field(t('UI_0159'), result.gcsDisplay),
              _field(t('UI_0160'), result.gcspDisplay),
              if (result.hasUntestableEssentialComponent)
                _notice(
                  t('UI_0205'),
                )
              else ...[
                _field(
                  t('UI_0206'),
                  result.interpretation ?? t('UI_0207'),
                ),
                if (result.hasUntestablePupillaryComponent)
                  _notice(
                    t('UI_0208'),
                  ),
              ],
            ],
          ),
          pw.SizedBox(height: 10),
          _safetyNotice(),
          if (plano.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            _sectionTitle(t('UI_0209')),
            pw.SizedBox(height: 4),
            _mutedText(
              t('UI_0210'),
            ),
            pw.SizedBox(height: 8),
            ...plano.map(_planoItem),
          ],
        ],
      ),
    );
  }

  static pw.Widget _documentHeader() {
    return pw.Container(
      width: double.infinity,
      padding: pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(
        color: PdfColors.teal700,
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            t('UI_0211'),
            style: pw.TextStyle(
              color: PdfColors.white,
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            t('UI_0212'),
            style: pw.TextStyle(color: PdfColors.white, fontSize: 10),
          ),
        ],
      ),
    );
  }

  static pw.Widget _section({
    required String title,
    required List<pw.Widget> children,
  }) {
    return pw.Container(
      width: double.infinity,
      padding: pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300, width: 0.8),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _sectionTitle(title),
          pw.SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  static pw.Widget _sectionTitle(String title) {
    return pw.Text(
      title,
      style: pw.TextStyle(
        fontSize: 14,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.teal900,
      ),
    );
  }

  static pw.Widget _field(String label, String value) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(bottom: 5),
      child: pw.RichText(
        text: pw.TextSpan(
          children: [
            pw.TextSpan(
              text: '$label: ',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  static pw.Widget _notice(String text) {
    return pw.Container(
      width: double.infinity,
      margin: pw.EdgeInsets.only(top: 6),
      padding: pw.EdgeInsets.all(9),
      decoration: pw.BoxDecoration(
        color: PdfColors.amber50,
        border: pw.Border.all(color: PdfColors.amber300, width: 0.8),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Text(text, style: pw.TextStyle(fontSize: 10.5)),
    );
  }

  static pw.Widget _safetyNotice() {
    return pw.Container(
      width: double.infinity,
      padding: pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        border: pw.Border.all(color: PdfColors.grey400, width: 0.6),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Text(
        t('UI_0213'),
        style: pw.TextStyle(fontSize: 10.5, fontStyle: pw.FontStyle.italic),
      ),
    );
  }

  static pw.Widget _mutedText(String text) {
    return pw.Text(
      text,
      style: pw.TextStyle(fontSize: 10.5, color: PdfColors.grey800),
    );
  }

  static pw.Widget _planoItem(DiagnosticoCompleto d) {
    return pw.Container(
      width: double.infinity,
      margin: pw.EdgeInsets.only(bottom: 10),
      padding: pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300, width: 0.8),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _field(t('UI_0214'), d.descricao),
          _field(t('UI_0215'), d.necessidade),
          _field(t('UI_0216'), d.sinaisCompat.toString()),
          if (d.sinaisJustificadores.isNotEmpty)
            _listBlock(t('UI_PDF_JUSTIFICATION'), d.sinaisJustificadores),
          if (d.resultado != null && d.resultado!.trim().isNotEmpty)
            _field(t('UI_0217'), d.resultado!),
          if (d.indicadores.isNotEmpty) _listBlock(t('UI_PDF_INDICATORS'), d.indicadores),
          if (d.intervencoes.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              t('UI_0099'),
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 2),
            ...d.intervencoes.map(_intervencaoItem),
          ],
        ],
      ),
    );
  }

  static pw.Widget _listBlock(String label, List<String> values) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(bottom: 5),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('$label:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 2),
          ...values.map(
            (value) => pw.Padding(
              padding: pw.EdgeInsets.only(left: 8, bottom: 2),
              child: pw.Text('- $value'),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _intervencaoItem(IntervencaoCompleta intervencao) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(left: 8, bottom: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('- ${intervencao.descricao}'),
          if (intervencao.acoes.isNotEmpty)
            pw.Padding(
              padding: pw.EdgeInsets.only(left: 10, top: 2),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    t('UI_0218'),
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                  ...intervencao.acoes.map(
                    (acao) => pw.Padding(
                      padding: pw.EdgeInsets.only(left: 8, bottom: 2),
                      child: pw.Text('- $acao'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PdfFonts {
  final pw.Font regular;
  final pw.Font bold;
  final pw.Font italic;

  _PdfFonts({
    required this.regular,
    required this.bold,
    required this.italic,
  });
}
