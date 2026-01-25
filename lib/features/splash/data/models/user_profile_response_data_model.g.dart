// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_response_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileResponseDataModelAdapter
    extends TypeAdapter<UserProfileResponseDataModel> {
  @override
  final int typeId = 1;

  @override
  UserProfileResponseDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfileResponseDataModel(
      id: fields[0] as String,
      code: fields[1] as String,
      role: fields[2] as String,
      phone: fields[3] as String,
      email: fields[4] as String,
      gender: fields[5] as String,
      faculty: fields[10] as UserProfileUniversityFacultySpecializationsModel,
      username: fields[7] as UserProfileResponseDataLocalizedNameModel,
      lastname: fields[8] as UserProfileResponseDataLocalizedNameModel,
      firstname: fields[9] as UserProfileResponseDataLocalizedNameModel,
      profilePic: fields[6] as UserProfileResponseDataProfilePicModel,
      university:
          fields[11] as UserProfileUniversityFacultySpecializationsModel,
      specializations: (fields[12] as List)
          .cast<UserProfileUniversityFacultySpecializationsModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserProfileResponseDataModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.code)
      ..writeByte(2)
      ..write(obj.role)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.gender)
      ..writeByte(6)
      ..write(obj.profilePic)
      ..writeByte(7)
      ..write(obj.username)
      ..writeByte(8)
      ..write(obj.lastname)
      ..writeByte(9)
      ..write(obj.firstname)
      ..writeByte(10)
      ..write(obj.faculty)
      ..writeByte(11)
      ..write(obj.university)
      ..writeByte(12)
      ..write(obj.specializations);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileResponseDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
