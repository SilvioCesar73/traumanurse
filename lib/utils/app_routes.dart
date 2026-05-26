import 'package:flutter/material.dart';
import 'package:glasgow_app/screens/sinais_sintomas_screen.dart';
import '../screens/identificacao_screen.dart';
import '../screens/ocular_screen.dart';
import '../screens/verbal_screen.dart';
import '../screens/motora_screen.dart';
import '../screens/pupilar_screen.dart';
import '../screens/resultado_screen.dart';
import '../screens/resultados_salvos_screen.dart';
import '../screens/sobre_screen.dart';
import '../screens/como_avaliar_screen.dart';
import '../screens/creditos_screen.dart';
import '../screens/login_screen.dart';
import '../screens/menu_screen.dart';
import '../screens/cadastro_screen.dart';
import '../screens/politica_privacidade_screen.dart';
import '../screens/plano_assistencial_screen.dart';
import '../screens/processo_enfermagem_screen.dart';

class AppRoutes {
  static const login = '/login';
  static const menu = '/menu';
  static const cadastro = '/cadastro';
  static const politicaPrivacidade = '/politica-privacidade';
  static const identificacao = '/identificacao';
  static const ocular = '/ocular';
  static const verbal = '/verbal';
  static const motora = '/motora';
  static const pupilar = '/pupilar';
  static const resultado = '/resultado';
  static const resultadosSalvos = '/resultados-salvos';
  static const sobre = '/sobre';
  static const comoAvaliar = '/como-avaliar';
  static const creditos = '/creditos';
  static const sinaisSintomas = '/sinais-sintomas';
  static const planoAssistencial = '/plano-assistencial';
  static const processoEnfermagem = '/processo-enfermagem';

  /// Tabela central de rotas da aplicação.
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (_) => LoginScreen(),
      menu: (_) => MenuPrincipal(),
      cadastro: (_) => CadastroScreen(),
      politicaPrivacidade: (_) => PoliticaPrivacidadeScreen(),
      identificacao: (_) => IdentificacaoScreen(),
      ocular: (_) => OcularScreen(),
      verbal: (_) => VerbalScreen(),
      motora: (_) => MotoraScreen(),
      pupilar: (_) => PupilarScreen(),
      resultado: (_) => ResultadoScreen(),
      resultadosSalvos: (_) => ResultadosSalvosScreen(),
      sobre: (_) => SobreScreen(),
      comoAvaliar: (_) => ComoAvaliarScreen(),
      creditos: (_) => CreditosScreen(),
      sinaisSintomas: (_) => SinaisSintomasScreen(),
      planoAssistencial: (_) => PlanoAssistencialScreen(),
      processoEnfermagem: (_) => ProcessoEnfermagemScreen(),
    };
  }
}
