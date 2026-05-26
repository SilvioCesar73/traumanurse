import 'package:flutter/material.dart';
import '../models/avaliacao.dart';
import '../utils/app_routes.dart';
import '../services/gcs_service.dart';

import '../i18n/app_texts.dart';
class ResultadoScreen extends StatefulWidget {
  ResultadoScreen({super.key});

  @override
  State<ResultadoScreen> createState() => _ResultadoScreenState();
}

class _ResultadoScreenState extends State<ResultadoScreen> {
  Color _backgroundColor(GcsResult result) {
    if (!result.isGcsCalculable) return Colors.blueGrey.shade800;
    if (result.gcs! <= 8) return Colors.red.shade900;
    if (result.gcs! <= 12) return Colors.orange.shade700;
    return Colors.green.shade700;
  }

  Widget _resultLine(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Text(
        '$label: $value',
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Avaliacao avaliacao =
        ModalRoute.of(context)!.settings.arguments as Avaliacao;
    final result = GcsService.calculate(avaliacao);
    final corFundo = _backgroundColor(result);

    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0152'))),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        color: corFundo,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('UI_MANUAL_OUTCOMES'),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              _resultLine(t('date'), '${avaliacao.data}  |  ${t('time')}: ${avaliacao.hora}'),
              _resultLine(t('UI_0042'), avaliacao.identificador),
              _resultLine(
                t('UI_0153'),
                avaliacao.identificadorSecundario ?? t('UI_0154'),
              ),
              SizedBox(height: 20),
              _resultLine(t('UI_0155'), GcsService.componentDisplay(avaliacao.ocular)),
              _resultLine(t('UI_0156'), GcsService.componentDisplay(avaliacao.verbal)),
              _resultLine(t('UI_0157'), GcsService.componentDisplay(avaliacao.motora)),
              _resultLine(t('UI_0158'), GcsService.pupillaryDisplay(avaliacao.pupilar)),
              SizedBox(height: 20),
              _resultLine(t('UI_0159'), result.gcsDisplay),
              _resultLine(t('UI_0160'), result.gcspDisplay),
              SizedBox(height: 20),
              if (result.hasUntestableEssentialComponent)
                Text(
                  t('UI_0161'),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                )
              else ...[
                Text(
                  '${t('scale_interpretation')}: ${result.interpretation}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (result.hasUntestablePupillaryComponent) ...[
                  SizedBox(height: 8),
                  Text(
                    t('UI_0162'),
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ],
              ],
              SizedBox(height: 28),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.sinaisSintomas,
                        arguments: avaliacao,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: Text(t('UI_0163')),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade100,
                      foregroundColor: Colors.red.shade900,
                    ),
                    child: Text(t('exit')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
