import 'package:gradia/core/shared/models/cart_courses_model.dart';
import 'package:hive/hive.dart';

part 'cart_courses_list_model.g.dart';

@HiveType(typeId: 5)
class CartCoursesListModel {
  @HiveField(0)
  final List<CartCoursesModel> courses;

  CartCoursesListModel({required this.courses});
}
