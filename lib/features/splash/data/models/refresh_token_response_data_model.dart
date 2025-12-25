class RefreshTokenResponseDataModel {
  final String accessToken;

  RefreshTokenResponseDataModel({required this.accessToken});

  factory RefreshTokenResponseDataModel.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponseDataModel(accessToken: json["access_token"] ?? "");
  }
}
