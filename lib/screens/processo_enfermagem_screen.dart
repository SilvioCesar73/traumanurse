import 'package:flutter/material.dart';

import '../i18n/app_texts.dart';
class ProcessoEnfermagemScreen extends StatelessWidget {
  ProcessoEnfermagemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0120'))),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('UI_0121'),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              SizedBox(height: 12),
              Text(
                t('UI_0122'),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                t('UI_0123'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 12),
              Text(
                t('UI_0124'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0125'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0126'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0127'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0128'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 12),
              Text(
                t('UI_0129'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                'Importante:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0130'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 24),
              Text(
                t('UI_0131'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0132'),
                style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0133'),
                style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0134'),
                style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
              ),
              SizedBox(height: 8),
              Text(
                t('UI_0135'),
                style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
