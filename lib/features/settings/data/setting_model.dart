import 'package:hive/hive.dart';

part 'setting_model.g.dart';

@HiveType(typeId: 4)
class SettingModel {
  @HiveField(0)
  final bool? isDarkMode;

  SettingModel({required this.isDarkMode});
}
