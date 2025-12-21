import 'package:gradia/core/network/end_ponits.dart';

class ErrorModel {
  final String message;
  final bool success;

  ErrorModel({required this.message, required this.success});
  factory ErrorModel.fromJson(Map<String, dynamic> jsonData) {
    return ErrorModel(
      message: jsonData[ApiKey.message] ?? 'Unknown error',
      success: jsonData[ApiKey.success] ?? false,
    );
  }
}
