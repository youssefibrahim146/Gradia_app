class VerifyAccountResponseModel {
  final bool success;
  final String message;
  final DateTime timestamp;

  VerifyAccountResponseModel({required this.success, required this.message, required this.timestamp});

  factory VerifyAccountResponseModel.fromJson(Map<String, dynamic> json) {
    return VerifyAccountResponseModel(success: json["success"], message: json["message"], timestamp: DateTime.parse(json["timestamp"]));
  }
}
