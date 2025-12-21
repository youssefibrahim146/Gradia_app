import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';

import 'package:gradia/features/sign_up/data/model/sign_up_request_model.dart';
import 'package:gradia/features/sign_up/data/model/sign_up_response_model.dart';

class SignUpRepo {
  final ApiConsumer api;

  SignUpRepo({required this.api});

  Future<SignUpResponseModel> signUp(SignUpRequestModel request) async {
    try {
      final response = await api.post(
        EndPoint.signUp,
        data: request.toFormData(),
        isFromData: true,
      );

      return SignUpResponseModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
