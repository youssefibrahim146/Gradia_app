class ForgetPasswordResponseModel {
  final bool success;
  final String message;
  final DateTime timestamp;

  ForgetPasswordResponseModel({
    required this.success,
    required this.message,
    required this.timestamp,
  });

  
  factory ForgetPasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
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