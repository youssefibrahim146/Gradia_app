import 'package:hive/hive.dart';

part 'cart_courses_model.g.dart';

@HiveType(typeId: 6)
class CartCoursesModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String code;

  CartCoursesModel({required this.id, required this.code});
}
