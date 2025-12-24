class RefreshTokenRequestModel {
  final String deviceId;
  final String refreshToken;

  RefreshTokenRequestModel({required this.deviceId, required this.refreshToken});

  Map<String, dynamic> toJson() {
    return {"deviceId": deviceId, "refresh_token": refreshToken};
  }
}
