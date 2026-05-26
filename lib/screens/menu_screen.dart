import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import 'package:flutter/services.dart';

import '../i18n/app_texts.dart';
class MenuPrincipal extends StatelessWidget {
  MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: Text(
          'Trauma Nurse',
          style: TextStyle(
            color: Color(0xFF004D40), // Verde escuro
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              t('UI_0050'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 30),
            BotaoMenu(
              titulo: t('UI_0058'),
              rota: AppRoutes.identificacao,
            ),
            BotaoMenu(
              titulo: t('UI_0059'),
              rota: AppRoutes.sobre,
            ),
            BotaoMenu(
              titulo: t('UI_0011'),
              rota: AppRoutes.comoAvaliar,
            ),
            // Novo botão adicionado aqui 👇
            BotaoMenu(
              titulo: t('UI_0060'),
              rota: AppRoutes.processoEnfermagem,
            ),
            BotaoMenu(
              titulo: t('UI_0061'),
              rota: AppRoutes.resultadosSalvos,
            ),
            BotaoMenu(
              titulo: t('UI_0023'),
              rota: AppRoutes.creditos,
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: Text(t('logout')),
            ),
          ],
        ),
      ),
    );
  }
}

class BotaoMenu extends StatelessWidget {
  final String titulo;
  final String rota;

  BotaoMenu({super.key, required this.titulo, required this.rota});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, rota),
          child: Text(titulo),
        ),
      ),
    );
  }
}
