import 'package:gradia/features/auth/login/data/models/login_response_data_model.dart';

class LoginResponseModel {
  final String message;
  final LoginResponseDataModel data;

  LoginResponseModel({required this.message, required this.data});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(message: json["message"] ?? "", data: LoginResponseDataModel.fromJson(json["data"]));
  }

  Map<String, dynamic> toJson() {
    return {"data": data.toJson(), "message": message};
  }
}
