import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../utils/app_routes.dart';
import '../services/auth_service.dart';

import '../i18n/app_texts.dart';
class CadastroScreen extends StatefulWidget {
  CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmaSenhaController = TextEditingController();
  final Box _usuariosBox = Hive.box('usuarios');

  bool _mostrarSenha = false;
  bool _confirmoAviso = false;
  String? _erro;

  bool get _podeCadastrar {
    return _emailController.text.isNotEmpty &&
        _senhaController.text.isNotEmpty &&
        _confirmaSenhaController.text.isNotEmpty &&
        _confirmoAviso;
  }

  bool _senhaValida(String senha) {
    final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$');
    return regex.hasMatch(senha);
  }

  void _cadastrar() {
    final email = _emailController.text.trim();
    final senha = _senhaController.text;
    final confirmar = _confirmaSenhaController.text;

    if (_usuariosBox.containsKey(email)) {
      setState(() => _erro = t('UI_0001'));
      return;
    }

    if (senha != confirmar) {
      setState(() => _erro = t('UI_0002'));
      return;
    }

    if (!_senhaValida(senha)) {
      setState(() => _erro = t('UI_0003'));
      return;
    }

    _usuariosBox.put(email, AuthService.createPasswordRecord(senha));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t('UI_0004')),
        content: Text(t('UI_0005')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
            child: Text(t('button_ok')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('UI_0006'))),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                t('UI_0007'),
                style: TextStyle(color: Colors.amber, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              CheckboxListTile(
                value: _confirmoAviso,
                onChanged: (value) {
                  setState(() {
                    _confirmoAviso = value ?? false;
                    _erro = null;
                  });
                },
                title: Text(
                  t('UI_0008'),
                  style: TextStyle(color: Colors.white),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                checkboxShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                activeColor: Colors.orange,
              ),
              SizedBox(height: 16),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'E-mail'),
                onChanged: (_) => setState(() => _erro = null),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _senhaController,
                obscureText: !_mostrarSenha,
                decoration: InputDecoration(
                  labelText: t('UI_MANUAL_PASSWORD'),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _mostrarSenha ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => _mostrarSenha = !_mostrarSenha),
                  ),
                ),
                onChanged: (_) => setState(() => _erro = null),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _confirmaSenhaController,
                obscureText: true,
                decoration: InputDecoration(labelText: t('UI_0009')),
                onChanged: (_) => setState(() => _erro = null),
              ),
              SizedBox(height: 16),
              if (_erro != null)
                Text(
                  _erro!,
                  style: TextStyle(color: Colors.redAccent),
                  textAlign: TextAlign.center,
                ),
              SizedBox(height: 24),
              ElevatedButton(
                    onPressed: _podeCadastrar ? _cadastrar : null,
                    style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0), // Aumenta o tamanho do botão
                    textStyle: TextStyle(fontSize: 18), // Aumenta o tamanho da fonte, se quiser
                    ),
                    child: Text(t('UI_MANUAL_REGISTER')),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t('UI_0010')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
