// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plano.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlanoAdapter extends TypeAdapter<Plano> {
  @override
  final int typeId = 4;

  @override
  Plano read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Plano(
      descricao: fields[0] as String,
      necessidade: fields[1] as String,
      sinaisCompat: fields[2] as int,
      resultado: fields[3] as String?,
      indicadores: (fields[4] as List).cast<String>(),
      intervencoes: (fields[5] as List).cast<IntervencaoCompleta>(),
      createdAt: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Plano obj) {
    writer
      ..writeByte(7)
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
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlanoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
