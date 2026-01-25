// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_university_faculty_specializations_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileUniversityFacultySpecializationsModelAdapter
    extends TypeAdapter<UserProfileUniversityFacultySpecializationsModel> {
  @override
  final int typeId = 7;

  @override
  UserProfileUniversityFacultySpecializationsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfileUniversityFacultySpecializationsModel(
      id: fields[0] as String,
      name: fields[1] as UserProfileResponseDataLocalizedNameModel,
    );
  }

  @override
  void write(BinaryWriter writer,
      UserProfileUniversityFacultySpecializationsModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileUniversityFacultySpecializationsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
