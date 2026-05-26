import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/app_texts.dart';

class CreditosScreen extends StatelessWidget {
  CreditosScreen({super.key});

  void _abrirLinkGrupo() async {
    final url = 'http://dgp.cnpq.br/dgp/espelhogrupo/786468';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  void _abrirLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _enviarEmail(String email) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0023'))),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('authors'),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              SizedBox(height: 10),
              Text(
                t('UI_0024'),
                style: TextStyle(color: Colors.white),
              ),
              GestureDetector(
                onTap: () => _enviarEmail('junioejorge@gmail.com'),
                child: Text(
                  '   ✉️ junioejorge@gmail.com',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              GestureDetector(
                onTap: () => _abrirLink('https://orcid.org/0009-0001-7959-4213'),
                child: Text(
                  '   ORCID: 0009-0001-7959-4213',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              GestureDetector(
                onTap: () => _abrirLink('http://lattes.cnpq.br/6451423824546356'),
                child: Text(
                  '   Lattes: 6451423824546356',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0025'),
                style: TextStyle(color: Colors.white),
              ),
              GestureDetector(
                onTap: () => _enviarEmail('silvioenfermeiro73@gmail.com'),
                child: Text(
                  '   ✉️ silvioenfermeiro73@gmail.com',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              GestureDetector(
                onTap: () => _abrirLink('https://orcid.org/0000-0003-4745-3333'),
                child: Text(
                  '   ORCID: 0000-0003-4745-3333',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              GestureDetector(
                onTap: () => _abrirLink('http://lattes.cnpq.br/6343863490849672'),
                child: Text(
                  '   Lattes: 6343863490849672',
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0026'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0027'),
                style: TextStyle(color: Colors.white),
              ),
              GestureDetector(
                onTap: _abrirLinkGrupo,
                child: Text(
                  t('UI_0028'),
                  style: TextStyle(color: Colors.lightBlueAccent),
                ),
              ),

              SizedBox(height: 20),
              Text(
                t('UI_0029'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0030'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0031'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0032'),
                style: TextStyle(color: Colors.white),
              ),
              Text(
                t('UI_0033'),
                style: TextStyle(color: Colors.white),
              ),
              Text(
                t('UI_0034'),
                style: TextStyle(color: Colors.white),
              ),
              Text(
                t('UI_0035'),
                style: TextStyle(color: Colors.white),
              ),
              Text(
                t('UI_0036'),
                style: TextStyle(color: Colors.white),
              ),
              Text(
                t('UI_0037'),
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
