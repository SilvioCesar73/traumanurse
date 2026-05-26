import 'package:hive/hive.dart';

part 'plano.g.dart';

@HiveType(typeId: 4) // Corrigido: era 1, agora é 4
class Plano {
  @HiveField(0)
  final String descricao;

  @HiveField(1)
  final String necessidade;

  @HiveField(2)
  final int sinaisCompat;

  @HiveField(3)
  final String? resultado;

  @HiveField(4)
  final List<String> indicadores;

  @HiveField(5)
  final List<IntervencaoCompleta> intervencoes;

  @HiveField(6)
  final DateTime? createdAt;

  Plano({
    required this.descricao,
    required this.necessidade,
    required this.sinaisCompat,
    this.resultado,
    this.indicadores = const [],
    this.intervencoes = const [],
    this.createdAt,
  });
}

class IntervencaoCompleta {
  final String descricao;
  final List<String> acoes;

  IntervencaoCompleta({required this.descricao, this.acoes = const []});

  factory IntervencaoCompleta.fromJson(Map<String, dynamic> json) {
    return IntervencaoCompleta(
      descricao: json['descricao'],
      acoes: List<String>.from(json['acoes'] ?? []),
    );
  }
}
