class VerificationCodeResponseModel {
  final bool success;
  final String message;
  final DateTime timestamp;

  VerificationCodeResponseModel({
    required this.success,
    required this.message,
    required this.timestamp,
  });

  factory VerificationCodeResponseModel.fromJson(Map<String, dynamic> json) {
    return VerificationCodeResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
