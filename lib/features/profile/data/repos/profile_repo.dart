import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/profile/data/models/update_profile_data_request_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_profile_pic_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_university_faculty_specializations_model.dart';

class ProfileRepo {
  final ApiConsumer _api;

  ProfileRepo(this._api);

  Future<ApiResult<UserProfileResponseDataProfilePicModel>> updateProfilePic(File profilePic) async {
    try {
      final response = await _api.put(EndPoint.profilePic, data: {"profilePic": await MultipartFile.fromFile(profilePic.path, filename: profilePic.path.split('/').last)}, isFromData: true);

      UserProfileResponseDataModel userData = HiveHelper.user!;
      userData.profilePic = UserProfileResponseDataProfilePicModel.fromJson(response["data"]["profilePic"]);
      HiveHelper.saveUser(userData);
      return ApiResult.success(userData.profilePic);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }

  Future<ApiResult<bool>> updateProfileData(UpdateProfileDataRequestModel request) async {
    try {
      final response = await _api.put(EndPoint.userProfile, data: request.toJson());

      UserProfileResponseDataModel userData = HiveHelper.user!;
      userData.faculty = response["data"]["faculty"];
      userData.university = response["data"]["university"];
      userData.specializations = List<UserProfileUniversityFacultySpecializationsModel>.from(
        response["data"]["Specializations"].map((specialization) => UserProfileUniversityFacultySpecializationsModel.fromJson(specialization)),
      );
      userData.username = UserProfileResponseDataLocalizedNameModel(ar: response["data"]["username"]["ar"], en: response["data"]["username"]["en"]);
      userData.lastname = UserProfileResponseDataLocalizedNameModel(ar: response["data"]["lastname"]["ar"], en: response["data"]["lastname"]["en"]);
      userData.firstname = UserProfileResponseDataLocalizedNameModel(ar: response["data"]["firstname"]["ar"], en: response["data"]["firstname"]["en"]);
      HiveHelper.saveUser(userData);
      return ApiResult.success(true);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
