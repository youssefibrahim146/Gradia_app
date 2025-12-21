import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';

import 'package:gradia/features/verification_code/data/model/verification_code_request_model.dart';
import 'package:gradia/features/verification_code/data/model/verification_code_response_model.dart';

class VerificationCodeRepo {
  final ApiConsumer api;

  VerificationCodeRepo({required this.api});

  Future<VerificationCodeResponseModel> verifyCode(
    VerificationCodeRequestModel request,
  ) async {
    try {
      final response = await api.patch(
        EndPoint.verfication,
        data: request.toJson(),
      );

      return VerificationCodeResponseModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
