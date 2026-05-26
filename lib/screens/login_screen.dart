import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../utils/app_routes.dart';
import '../services/auth_service.dart';

import '../i18n/app_texts.dart';
import '../i18n/language_code.dart';
import '../i18n/language_controller.dart';
class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool _mostrarSenha = false;
  bool _manterConectado = false;
  String? _erro;

  bool get _podeEnviar =>
      _usuarioController.text.isNotEmpty && _senhaController.text.isNotEmpty;

  void _realizarLogin() {
    final email = _usuarioController.text.trim();
    final senha = _senhaController.text;
    final box = Hive.box('usuarios');

    if (!box.containsKey(email)) {
      setState(() => _erro = t('UI_0047'));
      return;
    }

    final registroSalvo = box.get(email);

    if (AuthService.verifyPassword(senha, registroSalvo)) {
      Navigator.pushReplacementNamed(context, AppRoutes.menu);
      return;
    }

    if (AuthService.legacyPasswordMatches(senha, registroSalvo)) {
      box.put(email, AuthService.createPasswordRecord(senha));
      Navigator.pushReplacementNamed(context, AppRoutes.menu);
      return;
    }

    if (AuthService.isLegacyPlainTextRecord(registroSalvo)) {
      setState(() => _erro = t('UI_0048'));
      return;
    }

    setState(() => _erro = t('UI_0049'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 60),
              Center(
                child: Text(
                  'Trauma Nurse',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Text(
                  t('UI_0050'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ),

              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(t('UI_LANGUAGE_LABEL'), style: TextStyle(color: Colors.white70)),
                    DropdownButton<LanguageCode>(
                      value: LanguageController.instance.activeLanguage,
                      dropdownColor: Color(0xFF00695C),
                      style: TextStyle(color: Colors.white),
                      underline: Container(height: 1, color: Colors.orange),
                      items: LanguageCode.values
                          .map(
                            (language) => DropdownMenuItem<LanguageCode>(
                              value: language,
                              child: Text(
                                language == LanguageCode.pt
                                    ? t('UI_LANGUAGE_PT')
                                    : language == LanguageCode.en
                                        ? t('UI_LANGUAGE_EN')
                                        : t('UI_LANGUAGE_ES'),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (language) async {
                        if (language == null) return;
                        await LanguageController.instance.setLanguage(language);
                        if (mounted) setState(() {});
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Center(
                  child: Image.asset(
                  'assets/images/logo.png', // <- caminho do seu arquivo PNG
                  height: 120,
                ),
              ),
              SizedBox(height: 40),
              TextField(
                controller: _usuarioController,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelText: t('UI_0051'),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (_) => setState(() => _erro = null),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _senhaController,
                obscureText: !_mostrarSenha,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelText: t('UI_MANUAL_PASSWORD'),
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _mostrarSenha ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _mostrarSenha = !_mostrarSenha;
                      });
                    },
                  ),
                ),
                onChanged: (_) => setState(() => _erro = null),
              ),
              Row(
                children: [
                  Checkbox(
                    value: _manterConectado,
                    onChanged: (value) {
                      setState(() {
                        _manterConectado = value ?? false;
                      });
                    },
                  ),
                  Text(
                    t('UI_0052'),
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              if (_erro != null) ...[
                SizedBox(height: 10),
                Text(
                  _erro!,
                  style: TextStyle(color: Colors.redAccent),
                  textAlign: TextAlign.center,
                ),
              ],
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _podeEnviar ? _realizarLogin : null,
                child: Text(t('UI_MANUAL_LOGIN')),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.cadastro);
                },
                child: Text(
                  t('UI_0053'),
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(t('UI_0054')),
                      content: Text(
                        t('UI_0055'),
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
                child: Text(
                  t('UI_0056'),
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.politicaPrivacidade);
                },
                child: Text(
                  t('UI_0057'),
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
