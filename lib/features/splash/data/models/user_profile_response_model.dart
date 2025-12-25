import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class UserProfileResponseModel {
  final String message;
  final UserProfileResponseDataModel data;

  UserProfileResponseModel({required this.data, required this.message});

  factory UserProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return UserProfileResponseModel(message: json["message"] ?? "", data: UserProfileResponseDataModel.fromJson(json["data"]));
  }
}
