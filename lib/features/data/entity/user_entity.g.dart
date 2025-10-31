// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserEntityAdapter extends TypeAdapter<UserEntity> {
  @override
  final int typeId = 0;

  @override
  UserEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserEntity(
      id: fields[0] as String?,
      name: fields[1] as String,
      email: fields[2] as String,
      picture: fields[6] as String?,
      role: fields[4] as RoleEnum,
      gender: fields[5] as GenderEnum,
      isVerified: fields[10] as bool,
      country: fields[7] as String?,
      bio: fields[3] as String,
      city: fields[8] as String?,
      token: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserEntity obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.bio)
      ..writeByte(4)
      ..write(obj.role)
      ..writeByte(5)
      ..write(obj.gender)
      ..writeByte(6)
      ..write(obj.picture)
      ..writeByte(7)
      ..write(obj.country)
      ..writeByte(8)
      ..write(obj.city)
      ..writeByte(9)
      ..write(obj.token)
      ..writeByte(10)
      ..write(obj.isVerified);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
