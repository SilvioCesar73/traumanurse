import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../models/avaliacao.dart';
import '../models/plano.dart';
import '../models_hive/paciente_completo.dart';

import '../i18n/app_texts.dart';
class DataRetentionService {
  static Future<void> purgeExpiredRecords({
    Duration retention = const Duration(hours: 12),
  }) async {
    final now = DateTime.now();

    if (Hive.isBoxOpen('avaliacoes')) {
      await _purgeBox<Avaliacao>(
        Hive.box<Avaliacao>('avaliacoes'),
        now,
        retention,
        (item) => item.createdAt ?? _parseEvaluationDateTime(item.data, item.hora),
      );
    }

    if (Hive.isBoxOpen('planos')) {
      await _purgeBox<Plano>(
        Hive.box<Plano>('planos'),
        now,
        retention,
        (item) => item.createdAt,
      );
    }

    if (Hive.isBoxOpen('pacientes')) {
      await _purgeBox<PacienteCompleto>(
        Hive.box<PacienteCompleto>('pacientes'),
        now,
        retention,
        (item) => item.createdAt ??
            item.avaliacao.createdAt ??
            _parseEvaluationDateTime(item.avaliacao.data, item.avaliacao.hora),
      );
    }
  }

  static Future<void> _purgeBox<T>(
    Box<T> box,
    DateTime now,
    Duration retention,
    DateTime? Function(T item) createdAtOf,
  ) async {
    final keysToDelete = <dynamic>[];

    for (final key in box.keys) {
      final item = box.get(key);
      if (item == null) continue;
      final createdAt = createdAtOf(item);
      if (createdAt == null) continue;
      if (now.difference(createdAt) > retention) {
        keysToDelete.add(key);
      }
    }

    if (keysToDelete.isNotEmpty) {
      await box.deleteAll(keysToDelete);
    }
  }

  static DateTime? _parseEvaluationDateTime(String data, String hora) {
    try {
      return DateFormat('dd/MM/yyyy HH:mm').parseStrict('$data $hora');
    } catch (_) {
      return null;
    }
  }
}
