import 'package:gradia/features/home/data/models/banner_response_data_model.dart';

class BannerResponseModel {
  bool success;
  String message;
  List<BannerResponseDataModel> data;

  BannerResponseModel({required this.success, required this.message, required this.data});

  factory BannerResponseModel.fromJson(Map<String, dynamic> json) {
    return BannerResponseModel(success: json["success"], message: json["message"], data: List<BannerResponseDataModel>.from(json["data"].map((banner) => BannerResponseDataModel.fromJson(banner))));
  }
}
