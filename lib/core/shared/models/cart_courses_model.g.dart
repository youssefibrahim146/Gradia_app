// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_courses_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CartCoursesModelAdapter extends TypeAdapter<CartCoursesModel> {
  @override
  final int typeId = 6;

  @override
  CartCoursesModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartCoursesModel(
      id: fields[0] as String,
      price: fields[1] as int,
      code: fields[2] as String,
      name: fields[3] as UserProfileResponseDataLocalizedNameModel,
      instructorName: fields[4] as UserProfileResponseDataLocalizedNameModel,
    );
  }

  @override
  void write(BinaryWriter writer, CartCoursesModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.price)
      ..writeByte(2)
      ..write(obj.code)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.instructorName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartCoursesModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
