import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'package:diacritic/diacritic.dart';
import 'package:hive/hive.dart';
import '../models/avaliacao.dart';
import '../models_hive/paciente_completo.dart';
import '../utils/app_routes.dart';

import '../i18n/app_texts.dart';
import '../services/clinical_asset_resolver.dart';
class PlanoAssistencialScreen extends StatefulWidget {
  PlanoAssistencialScreen({super.key});

  @override
  State<PlanoAssistencialScreen> createState() => _PlanoAssistencialScreenState();
}

class _PlanoAssistencialScreenState extends State<PlanoAssistencialScreen> {
  Avaliacao? avaliacao;
  List<String> sintomasMarcados = [];
  List<DiagnosticoCompleto> diagnosticos = [];
  bool carregando = true;
  bool salvando = false;
  bool planoSalvo = false;
  final Map<String, bool> blocosSelecionados = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(_inicializar);
  }

  Future<void> _inicializar() async {
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is Map) {
      avaliacao = args['avaliacao'] as Avaliacao?;
      sintomasMarcados = List<String>.from(args['sintomas'] ?? []);
    }

    final String jsonString =
        await rootBundle.loadString(ClinicalAssetResolver.diagnosticosPath(languageCode: avaliacao?.languageCode));
    final List<dynamic> jsonList = jsonDecode(jsonString);

    final List<DiagnosticoCompleto> resultados = [];

    for (final item in jsonList) {
      final Map<String, dynamic> itemMap = Map<String, dynamic>.from(item as Map);
      final List<String> sinais = _listaStringFlexivel(itemMap['sinais_e_sintomas']);

      final List<String> sinaisJustificadores = sinais.where((s) {
        final sinalNormalizado = _normalizar(s);
        return sintomasMarcados.any((marcado) => _normalizar(marcado) == sinalNormalizado);
      }).toList();

      if (sinaisJustificadores.isEmpty) continue;

      final List<String> indicadores = _listaStringFlexivel(itemMap['indicadores']);

      final List<IntervencaoCompleta> intervencoes =
          (itemMap['intervencoes'] as List? ?? [])
              .map((iv) => IntervencaoCompleta.fromJson(Map<String, dynamic>.from(iv)))
              .toList();

      resultados.add(DiagnosticoCompleto(
        descricao: itemMap['diagnostico_de_enfermagem']?.toString() ?? '',
        necessidade: itemMap['necessidade_humana']?.toString() ?? t('UI_0092'),
        sinaisCompat: sinaisJustificadores.length,
        sinaisJustificadores: sinaisJustificadores,
        resultado: itemMap['resultado']?.toString(),
        indicadores: indicadores,
        intervencoes: intervencoes,
        codigoCipeLocal: _valorTextoOpcional(itemMap['codigo_cipe_local']),
        prioridadeNaUrgenciaEmergencia:
            _valorTextoOpcional(itemMap['prioridade_na_urgencia_emergencia']),
        dominioNhb: _valorTextoOpcional(itemMap['dominio_nhb']),
        contextoRecomendado: _listaStringFlexivel(itemMap['contexto_recomendado']),
      ));
    }

    resultados.sort((a, b) => b.sinaisCompat.compareTo(a.sinaisCompat));

    if (!mounted) return;
    setState(() {
      diagnosticos = resultados;
      blocosSelecionados.clear();
      for (var i = 0; i < diagnosticos.length; i++) {
        final chave = _chaveBloco(diagnosticos[i], i);
        blocosSelecionados[chave] = diagnosticos[i].selecionadoParaImpressao;
      }
      carregando = false;
    });
  }

  String _normalizar(String texto) =>
      removeDiacritics(texto.toLowerCase().trim()).replaceAll(RegExp(r'\s+'), ' ');

  List<String> _listaStringFlexivel(dynamic valor) {
    if (valor == null) return [];
    if (valor is String) {
      final texto = valor.trim();
      if (texto.isEmpty) return [];
      try {
        final decodificado = jsonDecode(texto);
        if (decodificado is List) {
          return decodificado.map((e) => e.toString()).toList();
        }
      } catch (_) {
        return <String>[texto];
      }
      return <String>[texto];
    }
    if (valor is List) {
      return valor.map((e) => e.toString()).toList();
    }
    return <String>[valor.toString()];
  }

  String? _valorTextoOpcional(dynamic valor) {
    if (valor == null) return null;
    final texto = valor.toString().trim();
    return texto.isEmpty ? null : texto;
  }

  String _chaveBloco(DiagnosticoCompleto d, int index) {
    final codigo = d.codigoCipeLocal?.trim();
    if (codigo != null && codigo.isNotEmpty) return codigo;
    return '${d.descricao}_${d.necessidade}_$index';
  }

  int get _totalSelecionados => blocosSelecionados.values.where((v) => v).length;

  void _sincronizarSelecaoNosDiagnosticos() {
    for (var i = 0; i < diagnosticos.length; i++) {
      final chave = _chaveBloco(diagnosticos[i], i);
      diagnosticos[i].selecionadoParaImpressao = blocosSelecionados[chave] ?? false;
    }
  }

  void _selecionarTodos() {
    setState(() {
      for (var i = 0; i < diagnosticos.length; i++) {
        blocosSelecionados[_chaveBloco(diagnosticos[i], i)] = true;
      }
      _sincronizarSelecaoNosDiagnosticos();
    });
  }

  void _limparSelecao() {
    setState(() {
      for (var i = 0; i < diagnosticos.length; i++) {
        blocosSelecionados[_chaveBloco(diagnosticos[i], i)] = false;
      }
      _sincronizarSelecaoNosDiagnosticos();
    });
  }

  Future<void> _salvarPlano() async {
    if (avaliacao == null || salvando || planoSalvo) return;

    setState(() => salvando = true);
    _sincronizarSelecaoNosDiagnosticos();
    final totalSelecionados = _totalSelecionados;

    final paciente = PacienteCompleto(
      avaliacao: avaliacao!,
      planoDeCuidados: diagnosticos,
      createdAt: DateTime.now(),
      languageCode: avaliacao!.languageCode,
    );

    try {
      final box = Hive.isBoxOpen('pacientes')
          ? Hive.box<PacienteCompleto>('pacientes')
          : await Hive.openBox<PacienteCompleto>('pacientes');
      await box.add(paciente);

      if (!mounted) return;
      setState(() {
        salvando = false;
        planoSalvo = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            totalSelecionados > 0
                ? t('UI_PLAN_SAVED_SELECTED').replaceAll('{count}', totalSelecionados.toString())
                : t('UI_0093'),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => salvando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('UI_PLAN_SAVE_ERROR').replaceAll('{error}', e.toString()))),
      );
    }
  }

  Widget _avisoClinico() {
    return Card(
      color: Color(0xFFFFF3E0),
      margin: EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, color: Color(0xFFE65100)),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                t('UI_0094'),
                style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _barraSelecaoImpressao() {
    return Card(
      margin: EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('UI_BLOCKS_SELECTED_COUNT').replaceAll('{selected}', _totalSelecionados.toString()).replaceAll('{total}', diagnosticos.length.toString()),
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: diagnosticos.isEmpty || planoSalvo ? null : _selecionarTodos,
                  icon: Icon(Icons.done_all),
                  label: Text(t('UI_0095')),
                ),
                OutlinedButton.icon(
                  onPressed: diagnosticos.isEmpty || planoSalvo ? null : _limparSelecao,
                  icon: Icon(Icons.clear),
                  label: Text(t('UI_0096')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _diagnosticoCard(DiagnosticoCompleto d, int index) {
    final chave = _chaveBloco(d, index);
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: blocosSelecionados[chave] ?? false,
                  onChanged: planoSalvo
                      ? null
                      : (value) {
                          setState(() {
                            blocosSelecionados[chave] = value ?? false;
                            d.selecionadoParaImpressao = value ?? false;
                          });
                        },
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      '${t('diagnostic_suggestion')}: ${d.descricao}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
            if (blocosSelecionados[chave] == true)
              Padding(
                padding: EdgeInsets.only(left: 48, bottom: 6),
                child: Text(
                  t('UI_0097'),
                  style: TextStyle(
                    color: Color(0xFF00695C),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            SizedBox(height: 6),
            Text('${t('basic_human_need')}: ${d.necessidade}'),
            if (d.dominioNhb != null) Text('${t('bhn_domain')}: ${d.dominioNhb!}'),
            if (d.prioridadeNaUrgenciaEmergencia != null)
              Text('${t('emergency_priority')}: ${d.prioridadeNaUrgenciaEmergencia!}'),
            if (d.codigoCipeLocal != null)
              Text(
                '${t('local_code')}: ${d.codigoCipeLocal!}',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            Text("${t('UI_COMPATIBLE_SIGNS_LABEL')}: ${d.sinaisCompat}"),
            if (d.sinaisJustificadores.isNotEmpty) ...[
              SizedBox(height: 6),
              Text(t('UI_0098'),
                  style: TextStyle(fontWeight: FontWeight.w600)),
              for (final sinal in d.sinaisJustificadores) Text('• $sinal'),
            ],
            if (d.resultado != null) ...[
              SizedBox(height: 8),
              Text("${t('UI_EXPECTED_OUTCOME_LABEL')}: ${d.resultado!}"),
              for (final i in d.indicadores) Text('${t('indicator')}: $i'),
            ],
            if (d.intervencoes.isNotEmpty) ...[
              SizedBox(height: 8),
              Text(t('UI_0099'), style: TextStyle(fontWeight: FontWeight.w600)),
              for (final iv in d.intervencoes) ...[
                Text('• ${iv.descricao}'),
                for (final ac in iv.acoes) Text('  - $ac'),
              ]
            ]
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0038'))),
      body: carregando
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _avisoClinico(),
                if (diagnosticos.isNotEmpty) _barraSelecaoImpressao(),
                Expanded(
                  child: diagnosticos.isEmpty
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text(
                              t('UI_0100'),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.all(12),
                          itemCount: diagnosticos.length,
                          itemBuilder: (context, index) =>
                              _diagnosticoCard(diagnosticos[index], index),
                        ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: planoSalvo
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle, color: Color(0xFF00695C)),
                                SizedBox(width: 8),
                                Text(
                                  t('UI_0101'),
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  AppRoutes.menu,
                                  (route) => false,
                                );
                              },
                              icon: Icon(Icons.home),
                              label: Text(t('UI_0102')),
                            ),
                          ],
                        )
                      : SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: salvando ? null : _salvarPlano,
                            icon: Icon(Icons.save),
                            label: Text(
                              salvando ? t('saving') : t('UI_0103'),
                            ),
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}
