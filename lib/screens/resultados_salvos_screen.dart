import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models_hive/paciente_completo.dart';
import '../services/gcs_service.dart';
import '../services/pdf_service.dart';

import '../i18n/app_texts.dart';
import '../i18n/language_code.dart';
class ResultadosSalvosScreen extends StatefulWidget {
  ResultadosSalvosScreen({super.key});

  @override
  State<ResultadosSalvosScreen> createState() => _ResultadosSalvosScreenState();
}

class _ResultadosSalvosScreenState extends State<ResultadosSalvosScreen> {
  late Box<PacienteCompleto> box;
  String busca = '';

  String _tt(PacienteCompleto paciente, String key) {
    return AppTexts.instance.getFor(
      LanguageCodeExtension.fromString(paciente.languageCode),
      key,
    );
  }

  @override
  void initState() {
    super.initState();
    box = Hive.box<PacienteCompleto>('pacientes');
  }

  void _confirmarExclusao(PacienteCompleto paciente) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text(_tt(paciente, 'UI_0164')),
          ],
        ),
        content: Text(_tt(paciente, 'UI_0165')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_tt(paciente, 'cancel')),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              paciente.delete();
              setState(() {});
            },
            child: Text(_tt(paciente, 'delete'), style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  List<DiagnosticoCompleto> _blocosSelecionadosParaImpressao(PacienteCompleto paciente) {
    return paciente.planoDeCuidados
        .where((d) => d.selecionadoParaImpressao)
        .toList();
  }

  Future<void> _salvarPdf(PacienteCompleto paciente) async {
    final blocosSelecionados = _blocosSelecionadosParaImpressao(paciente);

    if (paciente.planoDeCuidados.isNotEmpty && blocosSelecionados.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _tt(paciente, 'UI_0166'),
          ),
        ),
      );
      return;
    }

    try {
      await PdfService.gerarPdfPaciente(
        paciente,
        planoOverride: blocosSelecionados,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            blocosSelecionados.isEmpty
                ? _tt(paciente, 'UI_0167')
                : '${_tt(paciente, 'pdf_generated_with')} ${blocosSelecionados.length} ${_tt(paciente, 'selected_blocks')}.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_tt(paciente, 'UI_PDF_GENERATE_ERROR').replaceAll('{error}', e.toString()))),
      );
    }
  }

  void _mostrarPlano(PacienteCompleto paciente) {
    final totalSelecionados = _blocosSelecionadosParaImpressao(paciente).length;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(_tt(paciente, 'UI_0168')),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  _tt(paciente, 'UI_BLOCKS_SELECTED_COUNT').replaceAll('{selected}', totalSelecionados.toString()).replaceAll('{total}', paciente.planoDeCuidados.length.toString()),
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              ...paciente.planoDeCuidados.map((d) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.selecionadoParaImpressao
                        ? _tt(paciente, 'UI_0169')
                        : _tt(paciente, 'UI_0170'),
                    style: TextStyle(
                      color: d.selecionadoParaImpressao
                          ? Color(0xFF00695C)
                          : Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text('🔶 ${_tt(paciente, 'diagnostic_suggestion')}: ${d.descricao}', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('🧬 ${_tt(paciente, 'need')}: ${d.necessidade}'),
                  Text("${_tt(paciente, 'UI_COMPATIBLE_SIGNS_EMOJI_LABEL')}: ${d.sinaisCompat}"),
                  if (d.sinaisJustificadores.isNotEmpty)
                    Text('📌 ${_tt(paciente, 'justification')}: ${d.sinaisJustificadores.join('; ')}'),
                  if (d.resultado != null) ...[
                    SizedBox(height: 6),
                    Text("${_tt(paciente, 'UI_EXPECTED_OUTCOME_EMOJI_LABEL')}: ${d.resultado!}"),
                    for (final i in d.indicadores)
                      Text('📈 ${_tt(paciente, 'indicator')}: $i'),
                  ],
                  if (d.intervencoes.isNotEmpty) ...[
                    Text(_tt(paciente, 'UI_0039')),
                    for (final iv in d.intervencoes) ...[
                      Text('  • ${iv.descricao}'),
                      for (final ac in iv.acoes)
                        Text('     🔹 $ac'),
                    ]
                  ],
                  Divider(),
                ],
              );
            }).toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_tt(paciente, 'close')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pacientes = box.values.toList();

    pacientes.sort((a, b) {
      final dataA = DateTime.tryParse(_converterData(a.avaliacao.data)) ?? DateTime(1900);
      final dataB = DateTime.tryParse(_converterData(b.avaliacao.data)) ?? DateTime(1900);
      return dataB.compareTo(dataA);
    });

    final filtrados = busca.isEmpty
        ? pacientes
        : pacientes.where((p) => p.avaliacao.identificador.toLowerCase().contains(busca.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(t('UI_0171')),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(
              decoration: InputDecoration(
                labelText: t('UI_0172'),
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => busca = value),
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: filtrados.isEmpty
                ? Center(child: Text(t('UI_0173')))
                : ListView.builder(
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final p = filtrados[index];
                      final result = GcsService.calculate(p.avaliacao);

                      return Card(
                        color: Color(0xFF00695C),
                        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          title: Text(
                            '${_tt(p, 'identification_code')}: ${p.avaliacao.identificador}',
                            style: TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            '${_tt(p, 'birth_date_if_available')}: ${p.avaliacao.identificadorSecundario ?? _tt(p, 'not_informed')}\n'
                            '${_tt(p, 'date')}: ${p.avaliacao.data} • ${_tt(p, 'time')}: ${p.avaliacao.hora}\n${_tt(p, 'gcs')}: ${result.gcsDisplay} • ${_tt(p, 'gcsp')}: ${result.gcspDisplay}',
                            style: TextStyle(color: Colors.white70),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.visibility, color: Colors.orangeAccent),
                                tooltip: t('UI_0174'),
                                onPressed: () => _mostrarPlano(p),
                              ),
                              IconButton(
                                icon: Icon(Icons.picture_as_pdf, color: Colors.white),
                                tooltip: t('UI_0175'),
                                onPressed: () => _salvarPdf(p),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.redAccent),
                                tooltip: t('UI_0176'),
                                onPressed: () => _confirmarExclusao(p),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _converterData(String? dataStr) {
    if (dataStr == null || dataStr.length != 10) return '1900-01-01';
    final partes = dataStr.split('/');
    if (partes.length != 3) return '1900-01-01';
    return '${partes[2]}-${partes[1]}-${partes[0]}';
  }
}
