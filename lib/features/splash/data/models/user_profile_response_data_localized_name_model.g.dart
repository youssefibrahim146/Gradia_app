// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_response_data_localized_name_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileResponseDataLocalizedNameModelAdapter
    extends TypeAdapter<UserProfileResponseDataLocalizedNameModel> {
  @override
  final int typeId = 2;

  @override
  UserProfileResponseDataLocalizedNameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfileResponseDataLocalizedNameModel(
      ar: fields[0] as String,
      en: fields[1] as String,
    );
  }

  @override
  void write(
      BinaryWriter writer, UserProfileResponseDataLocalizedNameModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.ar)
      ..writeByte(1)
      ..write(obj.en);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileResponseDataLocalizedNameModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
