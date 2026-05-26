import 'package:flutter/material.dart';

import '../i18n/app_texts.dart';
class ComoAvaliarScreen extends StatelessWidget {
  ComoAvaliarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0011'))),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t('UI_0012'),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              SizedBox(height: 12),
              Text(
                t('UI_0013'),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0014'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0015'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0016'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0017'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0018'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0019'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0020'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
              ),
              Text(
                t('UI_0021'),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                t('UI_0022'),
                style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
