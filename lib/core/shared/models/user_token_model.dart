import 'package:hive/hive.dart';

part 'user_token_model.g.dart';

@HiveType(typeId: 0)
class UserTokenModel {
  @HiveField(0)
  final String accessToken;
  @HiveField(1)
  final String refreshToken;

  UserTokenModel({required this.accessToken, required this.refreshToken});

  factory UserTokenModel.fromJson(Map<String, dynamic> json) => UserTokenModel(accessToken: json['access_token'], refreshToken: json['refresh_token']);
}
