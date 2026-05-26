import 'package:hive/hive.dart';
import '../models/avaliacao.dart';

part 'paciente_completo.g.dart';

@HiveType(typeId: 1)
class PacienteCompleto extends HiveObject {
  @HiveField(0)
  Avaliacao avaliacao;

  @HiveField(1)
  List<DiagnosticoCompleto> planoDeCuidados;

  @HiveField(2)
  DateTime? createdAt;

  @HiveField(3)
  String languageCode;

  PacienteCompleto({
    required this.avaliacao,
    required this.planoDeCuidados,
    this.createdAt,
    String? languageCode,
  }) : languageCode = languageCode ?? avaliacao.languageCode;
}

@HiveType(typeId: 2)
class DiagnosticoCompleto {
  @HiveField(0)
  String descricao;

  @HiveField(1)
  String necessidade;

  @HiveField(2)
  int sinaisCompat;

  @HiveField(3)
  String? resultado;

  @HiveField(4)
  List<String> indicadores;

  @HiveField(5)
  List<IntervencaoCompleta> intervencoes;

  @HiveField(6)
  List<String> sinaisJustificadores;

  @HiveField(7)
  String? codigoCipeLocal;

  @HiveField(8)
  String? prioridadeNaUrgenciaEmergencia;

  @HiveField(9)
  String? dominioNhb;

  @HiveField(10)
  List<String> contextoRecomendado;

  @HiveField(11)
  bool selecionadoParaImpressao;

  DiagnosticoCompleto({
    required this.descricao,
    required this.necessidade,
    required this.sinaisCompat,
    this.resultado,
    this.indicadores = const [],
    this.intervencoes = const [],
    this.sinaisJustificadores = const [],
    this.codigoCipeLocal,
    this.prioridadeNaUrgenciaEmergencia,
    this.dominioNhb,
    this.contextoRecomendado = const [],
    this.selecionadoParaImpressao = false,
  });
}

@HiveType(typeId: 3)
class IntervencaoCompleta {
  @HiveField(0)
  String descricao;

  @HiveField(1)
  List<String> acoes;

  IntervencaoCompleta({required this.descricao, this.acoes = const []});

  factory IntervencaoCompleta.fromJson(Map<String, dynamic> json) {
    return IntervencaoCompleta(
      descricao: json['descricao']?.toString() ?? '',
      acoes: List<String>.from(json['acoes'] ?? []),
    );
  }
}
