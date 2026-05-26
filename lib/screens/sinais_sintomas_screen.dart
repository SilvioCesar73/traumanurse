import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../models/necessidade.dart';
import '../models/avaliacao.dart';
import '../utils/app_routes.dart';
import '../services/gcs_service.dart';

import '../i18n/app_texts.dart';
import '../services/clinical_asset_resolver.dart';
class SinaisSintomasScreen extends StatefulWidget {
  SinaisSintomasScreen({Key? key}) : super(key: key);

  @override
  State<SinaisSintomasScreen> createState() => _SinaisSintomasScreenState();
}

class _SinaisSintomasScreenState extends State<SinaisSintomasScreen> {
  List<Necessidade> necessidades = [];
  Map<String, bool> sintomasSelecionados = {};
  Avaliacao? avaliacao;
  bool _jsonCarregado = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (avaliacao == null) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Avaliacao) {
        avaliacao = args;
      }
    }
    if (!_jsonCarregado) {
      _jsonCarregado = true;
      carregarJSON();
    }
  }

  Future<void> carregarJSON() async {
    final String response =
        await rootBundle.loadString(ClinicalAssetResolver.sinaisSintomasPath(languageCode: avaliacao?.languageCode));
    final List<dynamic> data = json.decode(response);
    setState(() {
      necessidades = data.map((json) => Necessidade.fromJson(json)).toList();
      for (var item in necessidades) {
        for (var sintoma in item.sintomas) {
          sintomasSelecionados[sintoma] = false;
        }
      }
    });
  }

  bool get algumSelecionado =>
      sintomasSelecionados.values.any((selecionado) => selecionado);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0177'))),
      body: necessidades.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (avaliacao != null)
                  Card(
                    color: Color(0xFFFFA726),
                    margin: EdgeInsets.all(12),
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${t('identification_code')}: ${avaliacao!.identificador}',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87),
                          ),
                          Text(
                            '${t('birth_date_if_available')}: ${avaliacao!.identificadorSecundario ?? t('not_informed')}',
                            style: TextStyle(color: Colors.black87),
                          ),
                          Text(
                            '${t('date')}: ${avaliacao!.data}  |  ${t('time')}: ${avaliacao!.hora}',
                            style: TextStyle(color: Colors.black87),
                          ),
                          Text(
                            '${t('gcs_classic')}: ${GcsService.calculate(avaliacao!).gcsDisplay}',
                            style: TextStyle(color: Colors.black87),
                          ),
                          Text(
                            '${t('gcsp_modified')}: ${GcsService.calculate(avaliacao!).gcspDisplay}',
                            style: TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                  ),
                Card(
                  color: Color(0xFFFFF3E0),
                  margin: EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      t('UI_0178'),
                      style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: necessidades.length,
                    itemBuilder: (context, index) {
                      final item = necessidades[index];
                      return Card(
                        color: Color(0xFFFFA726),
                        elevation: 2,
                        margin: EdgeInsets.all(8),
                        child: ExpansionTile(
                          title: Text(
                            '${item.grupo} — ${item.necessidade}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          children: item.sintomas.map((sintoma) {
                            return CheckboxListTile(
                              title: Text(
                                sintoma,
                                style: TextStyle(color: Colors.black87),
                              ),
                              value: sintomasSelecionados[sintoma],
                              onChanged: (bool? value) {
                                setState(() {
                                  sintomasSelecionados[sintoma] = value ?? false;
                                });
                              },
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        textStyle: TextStyle(fontSize: 18),
                      ),
                      onPressed: algumSelecionado
                          ? () {
                              final sintomasMarcados = sintomasSelecionados.entries
                                  .where((e) => e.value)
                                  .map((e) => e.key)
                                  .toList();

                              Navigator.pushNamed(
                                context,
                                AppRoutes.planoAssistencial,
                                arguments: {
                                  'avaliacao': avaliacao,
                                  'sintomas': sintomasMarcados,
                                },
                              );
                            }
                          : null,
                      child: Text(t('UI_0179')),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
