// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_courses_list_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CartCoursesListModelAdapter extends TypeAdapter<CartCoursesListModel> {
  @override
  final int typeId = 5;

  @override
  CartCoursesListModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartCoursesListModel(
      courses: (fields[0] as List).cast<CartCoursesModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, CartCoursesListModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.courses);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartCoursesListModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
