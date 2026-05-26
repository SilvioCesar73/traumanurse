import 'package:flutter/material.dart';
import 'package:diacritic/diacritic.dart';
import '../models/avaliacao.dart';
import '../database/app_database.dart';

import '../i18n/app_texts.dart';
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

    final db = AppDatabase();

    final todosSinais = await db.select(db.sinais).get();
    final sinalIds = todosSinais
        .where((s) => sintomasMarcados.any((sel) =>
            removeDiacritics(sel.toLowerCase()) ==
            removeDiacritics(s.descricao.toLowerCase())))
        .map((s) => s.id)
        .toList();

    final Map<int, int> scoreDiagnostico = {};
    final relacoes = await db.select(db.diagnosticoSinal).get();
    for (final rel in relacoes) {
      if (sinalIds.contains(rel.sinalId)) {
        scoreDiagnostico.update(rel.diagnosticoId, (v) => v + 1, ifAbsent: () => 1);
      }
    }

    final entriesOrdenadas = scoreDiagnostico.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    List<DiagnosticoCompleto> resultados = [];

    for (final entry in entriesOrdenadas) {
      final diag = await (db.select(db.diagnosticos)
            ..where((tbl) => tbl.id.equals(entry.key)))
          .getSingle();

      final necessidade = await (db.select(db.necessidades)
            ..where((tbl) => tbl.id.equals(diag.necessidadeId)))
          .getSingle();

      final resRel = await (db.select(db.diagnosticoResultado)
            ..where((tbl) => tbl.diagnosticoId.equals(diag.id)))
          .getSingleOrNull();

      String? resultado;
      List<String> indicadores = [];

      if (resRel != null) {
        final res = await (db.select(db.resultados)
              ..where((tbl) => tbl.id.equals(resRel.resultadoId)))
            .getSingle();
        resultado = res.descricao;

        final inds = await (db.select(db.resultadoIndicador)
              ..where((tbl) => tbl.resultadoId.equals(res.id)))
            .get();

        for (final ind in inds) {
          final i = await (db.select(db.indicadores)
                ..where((tbl) => tbl.id.equals(ind.indicadorId)))
              .getSingle();
          indicadores.add(i.descricao);
        }
      }

      final intervencoesRel = await (db.select(db.diagnosticoIntervencao)
            ..where((tbl) => tbl.diagnosticoId.equals(diag.id)))
          .get();

      List<IntervencaoCompleta> intervencoes = [];

      for (final iv in intervencoesRel) {
        final interv = await (db.select(db.intervencoes)
              ..where((tbl) => tbl.id.equals(iv.intervencaoId)))
            .getSingle();

        final acs = await (db.select(db.intervencaoAcao)
              ..where((tbl) => tbl.intervencaoId.equals(interv.id)))
            .get();

        final acoes = <String>[];
        for (final ac in acs) {
          final a = await (db.select(db.acoes)
                ..where((tbl) => tbl.id.equals(ac.acaoId)))
              .getSingle();
          acoes.add(a.descricao);
        }

        intervencoes.add(IntervencaoCompleta(descricao: interv.descricao, acoes: acoes));
      }

      resultados.add(DiagnosticoCompleto(
        descricao: diag.descricao,
        necessidade: necessidade.nome,
        sinaisCompat: entry.value,
        resultado: resultado,
        indicadores: indicadores,
        intervencoes: intervencoes,
      ));
    }

    setState(() {
      diagnosticos = resultados;
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0038'))),
      body: carregando
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: diagnosticos.length,
              itemBuilder: (context, index) {
                final d = diagnosticos[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('🔶 ${t('diagnostic_suggestion')}: ${d.descricao}',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('🧬 ${t('need')}: ${d.necessidade}'),
                        Text("${t('UI_COMPATIBLE_SIGNS_EMOJI_LABEL')}: ${d.sinaisCompat}"),
                        if (d.resultado != null) ...[
                          SizedBox(height: 8),
                          Text("${t('UI_EXPECTED_OUTCOME_EMOJI_LABEL')}: ${d.resultado!}"),
                          for (final i in d.indicadores)
                            Text('📈 ${t('indicator')}: $i'),
                        ],
                        if (d.intervencoes.isNotEmpty) ...[
                          SizedBox(height: 8),
                          Text(t('UI_0039')),
                          for (final iv in d.intervencoes) ...[
                            Text('  • ${iv.descricao}'),
                            for (final ac in iv.acoes)
                              Text('     🔹 $ac'),
                          ]
                        ]
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class DiagnosticoCompleto {
  final String descricao;
  final String necessidade;
  final int sinaisCompat;
  final String? resultado;
  final List<String> indicadores;
  final List<IntervencaoCompleta> intervencoes;

  DiagnosticoCompleto({
    required this.descricao,
    required this.necessidade,
    required this.sinaisCompat,
    this.resultado,
    this.indicadores = const [],
    this.intervencoes = const [],
  });
}

class IntervencaoCompleta {
  final String descricao;
  final List<String> acoes;

  IntervencaoCompleta({required this.descricao, this.acoes = const []});
}
