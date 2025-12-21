import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/features/verification_code/data/model/verification_code_response_model.dart';

part 'verification_code_state.freezed.dart';

@freezed
class VerificationCodeState with _$VerificationCodeState {
  const factory VerificationCodeState.initial() = _Initial;

  const factory VerificationCodeState.loading() = _Loading;
  const factory VerificationCodeState.success(VerificationCodeResponseModel data) =
      _Success;

  const factory VerificationCodeState.error(String message) = _Error;
}
