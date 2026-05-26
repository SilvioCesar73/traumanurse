import 'package:flutter/material.dart';
import '../models/avaliacao.dart';
import '../utils/app_routes.dart';

import '../i18n/app_texts.dart';
class PupilarScreen extends StatefulWidget {
  PupilarScreen({super.key});

  @override
  State<PupilarScreen> createState() => _PupilarScreenState();
}

class _PupilarScreenState extends State<PupilarScreen> {
  int? _pontuacaoSelecionada;

  final Map<int, String> opcoes = {
    0: t('UI_0136'),
    -1: t('UI_0137'),
    -2: t('UI_0138'),
    -9: t('UI_0068'),
  };

  void _avancarParaResultado(Avaliacao avaliacao) {
    avaliacao.pupilar = _pontuacaoSelecionada;
    Navigator.pushNamed(
      context,
      AppRoutes.resultado,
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
                      Icon(Icons.remove_red_eye_outlined,
                          size: 48, color: Colors.orange),
                      SizedBox(height: 8),
                      Text(
                        t('UI_0139'),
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
                    icon: Icons.check_circle_outline,
                    pontos: 0,
                    titulo: t('UI_0140'),
                    descricao:
                        t('UI_0141')),
                _buildItem(
                    icon: Icons.remove_circle_outline,
                    pontos: -1,
                    titulo: t('UI_0142'),
                    descricao:
                        t('UI_0143')),
                _buildItem(
                    icon: Icons.highlight_off,
                    pontos: -2,
                    titulo: t('UI_0144'),
                    descricao:
                        t('UI_0145')),
                _buildItem(
                    icon: Icons.block,
                    pontos: -9,
                    titulo: t('UI_0068'),
                    descricao:
                        t('UI_0146')),
                SizedBox(height: 12),
                Text(
                  t('UI_0147'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                ),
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
                      text: pontos == -9 ? 'NT – $titulo\n' : '${pontos > 0 ? '+' : ''}$pontos ponto${pontos.abs() == 1 ? '' : 's'} – $titulo\n',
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
      appBar: AppBar(title: Text(t('UI_0148'))),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('UI_0149'),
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
                        t('UI_0150'),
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
                          entry.key == -9 ? '${entry.value} (NT)' : '${entry.value} (${entry.key >= 0 ? '+' : ''}${entry.key}) ponto${entry.key.abs() == 1 ? '' : 's'}',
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
      ? () => _avancarParaResultado(avaliacao)
      : null,
  style: ElevatedButton.styleFrom(
    minimumSize: Size(200, 50), // Largura generosa pro texto
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  ),
  child: Text(t('UI_0151')),
),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
