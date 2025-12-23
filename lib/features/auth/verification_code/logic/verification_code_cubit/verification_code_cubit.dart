import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/api_result.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_response_model.dart';
import 'package:gradia/features/auth/verification_code/data/repos/verification_code_repo.dart';

part 'verification_code_cubit.freezed.dart';
part 'verification_code_state.dart';

class VerificationCodeCubit extends Cubit<VerificationCodeState> {
  final String email;
  final VerificationCodeRepo _repo;

  VerificationCodeCubit(this._repo, {required this.email}) : super(VerificationCodeState.initial());

  String otp = "";

  Future<void> verifyCode() async {
    emit(VerificationCodeState.loading());

    VerificationCodeRequestModel request = VerificationCodeRequestModel(email: email, otp: otp);
    ApiResult<VerificationCodeResponseModel> response = await _repo.verifyCode(request);
    response.when(
      success: (data) {
        emit(VerificationCodeState.success(data));
      },
      failure: (message) {
        emit(VerificationCodeState.failure(message.toString()));
      },
    );
  }
}
