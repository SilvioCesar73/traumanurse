class Necessidade {
  final String grupo;
  final String necessidade;
  final List<String> sintomas;

  Necessidade({
    required this.grupo,
    required this.necessidade,
    required this.sintomas,
  });

  factory Necessidade.fromJson(Map<String, dynamic> json) {
    return Necessidade(
      grupo: json['grupo'],
      necessidade: json['necessidade'],
      sintomas: List<String>.from(json['sintomas']),
    );
  }
}
