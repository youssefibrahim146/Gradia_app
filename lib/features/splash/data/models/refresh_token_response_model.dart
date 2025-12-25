import 'package:gradia/features/splash/data/models/refresh_token_response_data_model.dart';

class RefreshTokenResponseModel {
  final String message;
  final RefreshTokenResponseDataModel data;

  RefreshTokenResponseModel({required this.data, required this.message});

  factory RefreshTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponseModel(message: json["message"] ?? "", data: RefreshTokenResponseDataModel.fromJson(json["data"]));
  }
}
