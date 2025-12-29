import 'package:gradia/features/home/data/models/banner_response_data_image_model.dart';

class BannerResponseDataModel {
  DateTime createdAt, updatedAt;
  String id, createdBy, updatedBy;
  BannerResponseDataImageModel image;

  BannerResponseDataModel({required this.id, required this.image, required this.createdBy, required this.updatedBy, required this.createdAt, required this.updatedAt});

  factory BannerResponseDataModel.fromJson(Map<String, dynamic> json) {
    return BannerResponseDataModel(
      id: json["_id"],
      createdBy: json["createdBy"],
      updatedBy: json["updatedBy"],
      createdAt: DateTime.parse(json["createdAt"]),
      updatedAt: DateTime.parse(json["updatedAt"]),
      image: BannerResponseDataImageModel.fromJson(json["image"]),
    );
  }
}
