import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/avaliacao.dart';
import '../utils/app_routes.dart';
import 'package:flutter/services.dart';

import '../i18n/app_texts.dart';
import '../i18n/language_controller.dart';
class IdentificacaoScreen extends StatefulWidget {
  IdentificacaoScreen({super.key});

  @override
  State<IdentificacaoScreen> createState() => _IdentificacaoScreenState();
}

class _IdentificacaoScreenState extends State<IdentificacaoScreen> {
  late TextEditingController dataController;
  late TextEditingController horaController;
  final TextEditingController idPrimarioController = TextEditingController();
  final TextEditingController idSecundarioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final agora = DateTime.now();
    dataController = TextEditingController(text: DateFormat('dd/MM/yyyy').format(agora));
    horaController = TextEditingController(text: DateFormat('HH:mm').format(agora));
  }

  @override
  void dispose() {
    dataController.dispose();
    horaController.dispose();
    idPrimarioController.dispose();
    idSecundarioController.dispose();
    super.dispose();
  }

  void avancarParaAberturaOcular() {
    final avaliacao = Avaliacao(
      identificador: idPrimarioController.text.trim(),
      identificadorSecundario: idSecundarioController.text.trim().isEmpty
          ? null
          : idSecundarioController.text.trim(),
      data: dataController.text,
      hora: horaController.text,
      createdAt: DateTime.now(),
      languageCode: LanguageController.instance.activeCode,
    );

    Navigator.pushNamed(
      context,
      AppRoutes.ocular,
      arguments: avaliacao,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text(
          t('UI_0040'),
          style: TextStyle(color: Color(0xFF004D40)),
        ),
        iconTheme: IconThemeData(color: Color(0xFF004D40)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            CampoTexto(label: 'Data', controller: dataController, readOnly: true),
            CampoTexto(label: t('UI_0041'), controller: horaController, readOnly: true),
            CampoTexto(
              label: t('UI_0042'),
              controller: idPrimarioController,
              keyboardType: TextInputType.text,
              maxLength: 40,
            ),
            CampoTexto(
              label: t('UI_0043'),
              controller: idSecundarioController,
              keyboardType: TextInputType.datetime,
              inputFormat: DataNascimentoFormatter(),
            ),
            SizedBox(height: 5),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Icon(Icons.help_outline, color: Colors.white70),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(t('UI_0044')),
                      content: Text(
                        t('UI_0045'),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(t('UI_MANUAL_GOT_IT')),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: BorderSide(color: Colors.orange),
                  ),
                  child: Text(t('UI_MANUAL_BACK')),
                ),
                ElevatedButton(
                  onPressed: avancarParaAberturaOcular,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(t('UI_0046')),
                ),
              ],
            )
            ],
          ),
        ),
      ),
    );
  }
}

class CampoTexto extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool readOnly;
  final int? maxLength;
  final TextInputFormatter? inputFormat;

  CampoTexto({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType,
    this.readOnly = false,
    this.maxLength,
    this.inputFormat,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: keyboardType,
        inputFormatters: inputFormat != null ? [inputFormat!] : null,
        maxLength: maxLength,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white),
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class DataNascimentoFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();

    for (int i = 0; i < digitsOnly.length && i < 8; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digitsOnly[i]);
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}
