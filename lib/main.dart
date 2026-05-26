import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/avaliacao.dart';
import 'models/plano.dart';
import 'utils/app_routes.dart';
import 'screens/login_screen.dart';
import 'models_hive/paciente_completo.dart';
import 'services/data_retention_service.dart';
import 'i18n/app_texts.dart';
import 'i18n/language_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Registra adaptadores Hive usados pelo armazenamento local.
  Hive.registerAdapter(AvaliacaoAdapter());
  Hive.registerAdapter(PlanoAdapter());
  Hive.registerAdapter(PacienteCompletoAdapter());
  Hive.registerAdapter(DiagnosticoCompletoAdapter());
  Hive.registerAdapter(IntervencaoCompletaAdapter());

  // Abre as boxes locais antes de inicializar a interface.
  await Hive.openBox<Avaliacao>('avaliacoes');
  await Hive.openBox<Plano>('planos');
  await Hive.openBox('usuarios');
  await Hive.openBox<PacienteCompleto>('pacientes');

  await DataRetentionService.purgeExpiredRecords();

  await LanguageController.instance.loadSavedLanguage();
  await AppTexts.instance.loadAll(activeLanguage: LanguageController.instance.activeLanguage);

  runApp(const TraumaNurseApp());
}

class TraumaNurseApp extends StatelessWidget {
  const TraumaNurseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: LanguageController.instance,
      builder: (context, _) => MaterialApp(
        title: 'Trauma Nurse',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF004D40),
          primaryColor: Colors.orange,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.orange,
            primary: Colors.orange,
            onPrimary: Colors.white,
            secondary: Colors.orange,
            surface: const Color(0xFF004D40),
            onSurface: Colors.white,
            brightness: Brightness.dark,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontSize: 16),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          textTheme: const TextTheme(
            bodyMedium: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
        routes: AppRoutes.getRoutes(),
        home: LoginScreen(),
      ),
    );
  }

}
