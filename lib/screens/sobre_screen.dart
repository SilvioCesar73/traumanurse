import 'package:flutter/material.dart';

import '../i18n/app_texts.dart';
class SobreScreen extends StatelessWidget {
  SobreScreen({super.key});

  Widget _section(String title, String body) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.orange,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.white, fontSize: 15, height: 1.4),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_MANUAL_ABOUT'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Trauma Nurse',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              _section(
                t('purpose'),
                t('UI_0180'),
              ),
              _section(
                t('UI_0181'),
                t('UI_0182'),
              ),
              _section(
                t('UI_0183'),
                t('UI_0184'),
              ),
              _section(
                t('UI_0185'),
                t('UI_0186'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
