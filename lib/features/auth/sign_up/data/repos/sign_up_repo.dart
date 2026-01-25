import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_response_model.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_model.dart';

class SignUpRepo {
  final ApiConsumer _api;

  SignUpRepo(this._api);

  Future<ApiResult<SignUpResponseModel>> signUp(SignUpRequestModel request) async {
    try {
      final response = await _api.post(EndPoint.signUp, data: request.toJson(), isFromData: true);

      SignUpResponseModel signUpResponse = SignUpResponseModel.fromJson(response);
      return ApiResult.success(signUpResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e) {
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }

  Future<ApiResult<SignUpUniversityFacultySpecializationResponseModel>> getUniversitiesFacultiesSpecializations([String? universityId, String? facultyId]) async {
    try {
      String fullEndPoint = universityId == null && facultyId == null
          ? ""
          : universityId != null && facultyId == null
          ? "$universityId/${EndPoint.faculty}"
          : "$universityId/${EndPoint.faculty}/$facultyId/${EndPoint.specialization}";
      final response = await _api.get("${EndPoint.university}/$fullEndPoint");

      SignUpUniversityFacultySpecializationResponseModel specializationsResponse = SignUpUniversityFacultySpecializationResponseModel.fromJson(response);
      return ApiResult.success(specializationsResponse);
    } on ServerException catch (e) {
      return ApiResult.failure(e.errModel.message);
    } catch (e, s) {
      print(s);
      return ApiResult.failure("An unexpected error occurred: $e");
    }
  }
}
