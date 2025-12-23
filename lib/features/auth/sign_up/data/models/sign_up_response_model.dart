import "package:gradia/features/auth/sign_up/data/models/sign_up_user_data_model.dart";

class SignUpResponseModel {
  final bool success;
  final String message;
  final String timestamp;
  final SignUpUserDataModel data;

  SignUpResponseModel({required this.data, required this.success, required this.message, required this.timestamp});

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    print(json);
    return SignUpResponseModel(success: json["success"], message: json["message"], timestamp: json["timestamp"], data: SignUpUserDataModel.fromJson(json["data"]));
  }
}
