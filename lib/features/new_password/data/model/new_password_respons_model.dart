class NewPasswordResponsModel {
  final bool success;
  final String message;

  NewPasswordResponsModel({
    required this.success,
    required this.message,
  });

  factory NewPasswordResponsModel.fromJson(Map<String, dynamic> json) {
    return NewPasswordResponsModel(
      success: json['success'],
      message: json['message'],
    );
  }
}