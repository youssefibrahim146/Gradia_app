class RefreshTokenResponseModel {
  final bool success;
  final String accessToken;

  RefreshTokenResponseModel({required this.success, required this.accessToken});

  factory RefreshTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponseModel(success: json["success"] as bool, accessToken: json["access_token"] as String);
  }

  Map<String, dynamic> toJson() {
    return {"success": success, "access_token": accessToken};
  }
}
