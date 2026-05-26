import 'package:flutter/material.dart';

import '../i18n/app_texts.dart';
class PoliticaPrivacidadeScreen extends StatelessWidget {
  PoliticaPrivacidadeScreen({super.key});

  Widget _item(String texto) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified_user, color: Colors.orange, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              texto,
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0057'))),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('UI_0104'),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                t('UI_0105'),
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              _item(t('UI_0106')),
              _item(t('UI_0107')),
              _item(t('UI_0108')),
              _item(t('UI_0109')),
              _item(t('UI_0110')),
              _item(t('UI_0111')),
              _item(t('UI_0112')),
              _item(t('UI_0113')),
              _item(t('UI_0114')),
              SizedBox(height: 16),
              Text(
                t('UI_0115'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0116'),
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 24),
              Text(
                t('UI_0117'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0118'),
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 6),
              Text(
                t('UI_0119'),
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
