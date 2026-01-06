import 'package:gradia/features/course_details/data/models/video_material_response_data_model.dart';

class VideoMaterialResponseModel {
  final bool success;
  final String message;
  final DateTime timestamp;
  final VideoMaterialResponseDataModel data;

  VideoMaterialResponseModel({required this.data, required this.success, required this.message, required this.timestamp});

  factory VideoMaterialResponseModel.fromJson(Map<String, dynamic> json) {
    return VideoMaterialResponseModel(data: VideoMaterialResponseDataModel.fromJson(json["data"]), success: json["success"], message: json["message"], timestamp: DateTime.parse(json["timestamp"]));
  }
}
