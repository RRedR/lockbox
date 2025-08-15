// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VaultEntityAdapter extends TypeAdapter<VaultEntity> {
  @override
  final int typeId = 0;

  @override
  VaultEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VaultEntity(
      id: fields[0] as String,
      text: fields[1] as Uint8List,
      nonce: fields[2] as Uint8List,
      tag: fields[3] as Uint8List,
      salt: fields[4] as Uint8List,
    );
  }

  @override
  void write(BinaryWriter writer, VaultEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.text)
      ..writeByte(2)
      ..write(obj.nonce)
      ..writeByte(3)
      ..write(obj.tag)
      ..writeByte(4)
      ..write(obj.salt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VaultEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
