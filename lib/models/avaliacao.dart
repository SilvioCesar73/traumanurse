import 'package:hive/hive.dart';

part 'avaliacao.g.dart';

@HiveType(typeId: 0)
class Avaliacao extends HiveObject {
  @HiveField(0)
  final String identificador;

  @HiveField(1)
  final String data;

  @HiveField(2)
  final String hora;

  @HiveField(3)
  final String? identificadorSecundario;

  @HiveField(4)
  int? ocular;

  @HiveField(5)
  int? verbal;

  @HiveField(6)
  int? motora;

  @HiveField(7)
  int? pupilar;

  @HiveField(8)
  DateTime? createdAt;

  @HiveField(9)
  String languageCode;

  Avaliacao({
    required this.identificador,
    required this.data,
    required this.hora,
    this.identificadorSecundario,
    this.ocular,
    this.verbal,
    this.motora,
    this.pupilar,
    this.createdAt,
    this.languageCode = 'pt',
  });
}
