class LoginResponseDataModel {
  final String accessToken;
  final String refreshToken;

  LoginResponseDataModel({required this.accessToken, required this.refreshToken});

  factory LoginResponseDataModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseDataModel(accessToken: json["access_token"] ?? "", refreshToken: json["refresh_token"] ?? "");
  }

  Map<String, dynamic> toJson() {
    return {"access_token": accessToken, "refresh_token": refreshToken};
  }
}
