import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:gradia/features/new_password/data/model/new_password_respons_model.dart';

part 'new_password_state.freezed.dart';

@freezed
class NewPasswordState with _$NewPasswordState {
  const factory NewPasswordState.initial() = _Initial;

  const factory NewPasswordState.loading() = _Loading;
  const factory NewPasswordState.success(NewPasswordResponsModel data) =
      _Success;
  const factory NewPasswordState.error(String message) = _Error;
}
