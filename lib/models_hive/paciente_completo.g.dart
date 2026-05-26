// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paciente_completo.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PacienteCompletoAdapter extends TypeAdapter<PacienteCompleto> {
  @override
  final int typeId = 1;

  @override
  PacienteCompleto read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PacienteCompleto(
      avaliacao: fields[0] as Avaliacao,
      planoDeCuidados: (fields[1] as List).cast<DiagnosticoCompleto>(),
      createdAt: fields[2] as DateTime?,
      languageCode: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PacienteCompleto obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.avaliacao)
      ..writeByte(1)
      ..write(obj.planoDeCuidados)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.languageCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PacienteCompletoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DiagnosticoCompletoAdapter extends TypeAdapter<DiagnosticoCompleto> {
  @override
  final int typeId = 2;

  @override
  DiagnosticoCompleto read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiagnosticoCompleto(
      descricao: fields[0] as String,
      necessidade: fields[1] as String,
      sinaisCompat: fields[2] as int,
      resultado: fields[3] as String?,
      indicadores: (fields[4] as List).cast<String>(),
      intervencoes: (fields[5] as List).cast<IntervencaoCompleta>(),
      sinaisJustificadores: (fields[6] as List).cast<String>(),
      codigoCipeLocal: fields[7] as String?,
      prioridadeNaUrgenciaEmergencia: fields[8] as String?,
      dominioNhb: fields[9] as String?,
      contextoRecomendado: (fields[10] as List).cast<String>(),
      selecionadoParaImpressao: fields[11] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DiagnosticoCompleto obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.descricao)
      ..writeByte(1)
      ..write(obj.necessidade)
      ..writeByte(2)
      ..write(obj.sinaisCompat)
      ..writeByte(3)
      ..write(obj.resultado)
      ..writeByte(4)
      ..write(obj.indicadores)
      ..writeByte(5)
      ..write(obj.intervencoes)
      ..writeByte(6)
      ..write(obj.sinaisJustificadores)
      ..writeByte(7)
      ..write(obj.codigoCipeLocal)
      ..writeByte(8)
      ..write(obj.prioridadeNaUrgenciaEmergencia)
      ..writeByte(9)
      ..write(obj.dominioNhb)
      ..writeByte(10)
      ..write(obj.contextoRecomendado)
      ..writeByte(11)
      ..write(obj.selecionadoParaImpressao);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiagnosticoCompletoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class IntervencaoCompletaAdapter extends TypeAdapter<IntervencaoCompleta> {
  @override
  final int typeId = 3;

  @override
  IntervencaoCompleta read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IntervencaoCompleta(
      descricao: fields[0] as String,
      acoes: (fields[1] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, IntervencaoCompleta obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.descricao)
      ..writeByte(1)
      ..write(obj.acoes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IntervencaoCompletaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
