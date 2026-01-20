import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:hive/hive.dart';

part 'cart_courses_model.g.dart';

@HiveType(typeId: 6)
class CartCoursesModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final int price;
  @HiveField(2)
  final String code;
  @HiveField(3)
  final UserProfileResponseDataLocalizedNameModel name;
  @HiveField(4)
  final UserProfileResponseDataLocalizedNameModel instructorName;

  CartCoursesModel({required this.id, required this.price, required this.code, required this.name, required this.instructorName});
}
