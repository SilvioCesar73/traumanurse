import 'package:flutter/material.dart';
import '../models/avaliacao.dart';
import '../utils/app_routes.dart';

import '../i18n/app_texts.dart';
class OcularScreen extends StatefulWidget {
  OcularScreen({super.key});

  @override
  State<OcularScreen> createState() => _OcularScreenState();
}

class _OcularScreenState extends State<OcularScreen> {
  int? _pontuacaoSelecionada;

  final Map<int, String> opcoes = {
    4: t('UI_0080'),
    3: t('UI_0081'),
    2: t('UI_0082'),
    1: t('UI_0067'),
    -1: t('UI_0068'),
  };

  void _avancarParaVerbal(Avaliacao avaliacao) {
    avaliacao.ocular = _pontuacaoSelecionada == -1 ? null : _pontuacaoSelecionada;
    Navigator.pushNamed(
      context,
      AppRoutes.verbal,
      arguments: avaliacao,
    );
  }

  void _mostrarDuvida() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF1E1E1E),
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.55,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        builder: (context, scrollController) => Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Scrollbar(
            thumbVisibility: true,
            controller: scrollController,
            child: ListView(
              controller: scrollController,
              children: [
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.remove_red_eye_rounded,
                          size: 48, color: Colors.orange),
                      SizedBox(height: 8),
                      Text(
                        t('UI_0083'),
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                _buildItem(
                    icon: Icons.visibility,
                    pontos: 4,
                    titulo: t('UI_0080'),
                    descricao:
                        t('UI_0084')),
                _buildItem(
                    icon: Icons.record_voice_over_outlined,
                    pontos: 3,
                    titulo: t('UI_0081'),
                    descricao:
                        t('UI_0085')),
                _buildItem(
                    icon: Icons.touch_app_outlined,
                    pontos: 2,
                    titulo: t('UI_0082'),
                    descricao:
                        t('UI_0086')),
                _buildItem(
                    icon: Icons.visibility_off,
                    pontos: 1,
                    titulo: t('UI_0067'),
                    descricao:
                        t('UI_0087')),
                _buildItem(
                    icon: Icons.block,
                    pontos: 0,
                    titulo: t('UI_0068'),
                    descricao:
                        t('UI_0088')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(
      {required IconData icon,
      required int pontos,
      required String titulo,
      required String descricao}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.orange, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 14, color: Colors.white),
                children: [
                  TextSpan(
                      text: pontos == -1 ? 'NT – $titulo\n' : '$pontos ponto${pontos == 1 ? '' : 's'} – $titulo\n',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.orange)),
                  TextSpan(text: descricao),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Avaliacao avaliacao =
        ModalRoute.of(context)!.settings.arguments as Avaliacao;

    return Scaffold(
      backgroundColor: Color(0xFF004D40),
      appBar: AppBar(title: Text(t('UI_0089'))),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('UI_0090'),
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 12),
            Card(
              color: Color(0xFFFFF3E0),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.help_outline, color: Color(0xFFE65100)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        t('UI_0091'),
                        style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  for (var entry in opcoes.entries)
                    RadioListTile<int>(
                      activeColor: Colors.orange,
                      title: Text(
                          entry.key == -1 ? '${entry.value} (NT)' : '${entry.value} (${entry.key} ponto${entry.key == 1 ? '' : 's'})',
                          style: TextStyle(color: Colors.white)),
                      value: entry.key,
                      groupValue: _pontuacaoSelecionada,
                      onChanged: (value) {
                        setState(() {
                          _pontuacaoSelecionada = value;
                        });
                      },
                    ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: BorderSide(color: Colors.orange),
                  ),
                  onPressed: _mostrarDuvida,
                  child: Text(t('how_to_assess')),
                ),
                ElevatedButton(
                  onPressed: _pontuacaoSelecionada != null
                  ? () => _avancarParaVerbal(avaliacao)
                  : null,
                  style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
                  textStyle: TextStyle(fontSize: 18),
                ),
  child: Text(t('UI_0046')),
),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
