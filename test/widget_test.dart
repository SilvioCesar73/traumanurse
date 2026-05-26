import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:glasgow_app/models/avaliacao.dart';
import 'package:glasgow_app/models_hive/paciente_completo.dart';
import 'package:glasgow_app/screens/resultados_salvos_screen.dart';
import 'package:glasgow_app/services/auth_service.dart';
import 'package:glasgow_app/services/data_retention_service.dart';
import 'package:glasgow_app/services/gcs_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GcsService', () {
    test('calcula GCS completo sem NT', () {
      final avaliacao = Avaliacao(
        identificador: 'PAC-001',
        data: '23/05/2026',
        hora: '10:00',
        ocular: 4,
        verbal: 5,
        motora: 6,
        pupilar: 0,
      );

      final result = GcsService.calculate(avaliacao);

      expect(result.gcs, 15);
      expect(result.gcsp, 15);
      expect(result.gcsDisplay, '15');
      expect(result.gcspDisplay, '15');
    });

    test('não calcula GCS quando ocular é NT', () {
      final result = GcsService.calculate(Avaliacao(
        identificador: 'PAC-002',
        data: '23/05/2026',
        hora: '10:00',
        ocular: null,
        verbal: 5,
        motora: 6,
        pupilar: 0,
      ));

      expect(result.gcs, isNull);
      expect(result.gcsp, isNull);
      expect(result.gcsDisplay, 'NT');
    });

    test('não calcula GCS quando verbal é NT', () {
      final result = GcsService.calculate(Avaliacao(
        identificador: 'PAC-003',
        data: '23/05/2026',
        hora: '10:00',
        ocular: 4,
        verbal: null,
        motora: 6,
        pupilar: 0,
      ));

      expect(result.gcs, isNull);
      expect(result.gcsp, isNull);
    });

    test('não calcula GCS quando motora é NT', () {
      final result = GcsService.calculate(Avaliacao(
        identificador: 'PAC-004',
        data: '23/05/2026',
        hora: '10:00',
        ocular: 4,
        verbal: 5,
        motora: null,
        pupilar: 0,
      ));

      expect(result.gcs, isNull);
      expect(result.gcsp, isNull);
    });

    test('calcula GCS clássica, mas não GCS-P quando pupilar é NT', () {
      final result = GcsService.calculate(Avaliacao(
        identificador: 'PAC-005',
        data: '23/05/2026',
        hora: '10:00',
        ocular: 4,
        verbal: 5,
        motora: 6,
        pupilar: GcsService.untestablePupillaryScore,
      ));

      expect(result.gcs, 15);
      expect(result.gcsp, isNull);
      expect(result.gcspDisplay, 'NT');
    });
  });

  test('senha é armazenada com hash/salt e validada corretamente', () {
    final record = AuthService.createPasswordRecord('Senha@123');

    expect(record['passwordHash'], isNot('Senha@123'));
    expect(record['salt'], isNotNull);
    expect(AuthService.verifyPassword('Senha@123', record), isTrue);
    expect(AuthService.verifyPassword('SenhaErrada@123', record), isFalse);
  });

  group('DataRetentionService', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('trauma_nurse_test_');
      Hive.init(tempDir.path);
      if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(AvaliacaoAdapter());
      if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(PacienteCompletoAdapter());
      if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(DiagnosticoCompletoAdapter());
      if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(IntervencaoCompletaAdapter());
      await Hive.openBox<Avaliacao>('avaliacoes');
      await Hive.openBox<PacienteCompleto>('pacientes');
    });

    tearDown(() async {
      await Hive.deleteFromDisk();
      await tempDir.delete(recursive: true);
    });

    test('exclui registros com mais de 12 horas e mantém os recentes', () async {
      final avaliacoes = Hive.box<Avaliacao>('avaliacoes');
      await avaliacoes.add(Avaliacao(
        identificador: 'ANTIGO',
        data: '22/05/2026',
        hora: '08:00',
        createdAt: DateTime.now().subtract(const Duration(hours: 13)),
      ));
      await avaliacoes.add(Avaliacao(
        identificador: 'RECENTE',
        data: '23/05/2026',
        hora: '10:00',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ));

      await DataRetentionService.purgeExpiredRecords();

      expect(avaliacoes.values.map((e) => e.identificador), contains('RECENTE'));
      expect(avaliacoes.values.map((e) => e.identificador), isNot(contains('ANTIGO')));
    });
  });

  testWidgets('resultados salvos exibem código de identificação e botão Salvar PDF', (tester) async {
    final tempDir = await Directory.systemTemp.createTemp('trauma_nurse_widget_');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(AvaliacaoAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(PacienteCompletoAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(DiagnosticoCompletoAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(IntervencaoCompletaAdapter());
    final box = await Hive.openBox<PacienteCompleto>('pacientes');
    await box.add(PacienteCompleto(
      avaliacao: Avaliacao(
        identificador: 'PAC-TESTE',
        data: '23/05/2026',
        hora: '10:00',
        ocular: 4,
        verbal: 5,
        motora: 6,
        pupilar: 0,
        createdAt: DateTime.now(),
      ),
      planoDeCuidados: const [],
      createdAt: DateTime.now(),
    ));

    await tester.pumpWidget(MaterialApp(home: ResultadosSalvosScreen()));

    expect(find.textContaining('Código de identificação: PAC-TESTE'), findsOneWidget);
    expect(find.byTooltip('Salvar PDF'), findsOneWidget);

    await Hive.deleteFromDisk();
    await tempDir.delete(recursive: true);
  });
}
