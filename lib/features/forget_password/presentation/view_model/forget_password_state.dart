import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/features/forget_password/data/model/forget_password_response_model.dart';

part 'forget_password_state.freezed.dart';

@freezed
class ForgetPasswordState with _$ForgetPasswordState {
  const factory ForgetPasswordState.initial() = _Initial;

  const factory ForgetPasswordState.loading() = _Loading;
  const factory ForgetPasswordState.success(ForgetPasswordResponseModel data) =
      _Success;

  const factory ForgetPasswordState.error(String message) = _Error;
}
