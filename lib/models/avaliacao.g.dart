// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avaliacao.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AvaliacaoAdapter extends TypeAdapter<Avaliacao> {
  @override
  final int typeId = 0;

  @override
  Avaliacao read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Avaliacao(
      identificador: fields[0] as String,
      data: fields[1] as String,
      hora: fields[2] as String,
      identificadorSecundario: fields[3] as String?,
      ocular: fields[4] as int?,
      verbal: fields[5] as int?,
      motora: fields[6] as int?,
      pupilar: fields[7] as int?,
      createdAt: fields[8] as DateTime?,
      languageCode: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Avaliacao obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.identificador)
      ..writeByte(1)
      ..write(obj.data)
      ..writeByte(2)
      ..write(obj.hora)
      ..writeByte(3)
      ..write(obj.identificadorSecundario)
      ..writeByte(4)
      ..write(obj.ocular)
      ..writeByte(5)
      ..write(obj.verbal)
      ..writeByte(6)
      ..write(obj.motora)
      ..writeByte(7)
      ..write(obj.pupilar)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.languageCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AvaliacaoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
