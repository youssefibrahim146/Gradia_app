class NewPasswordResponseModel {
  final bool success;
  final String message;

  NewPasswordResponseModel({required this.success, required this.message});

  factory NewPasswordResponseModel.fromJson(Map<String, dynamic> json) {
    return NewPasswordResponseModel(success: json['success'], message: json['message']);
  }
}
