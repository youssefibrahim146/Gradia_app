import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/device_fingerprint_healper.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:gradia/features/splash/data/models/refresh_token_request_model.dart';
import 'package:gradia/features/splash/data/models/refresh_token_response_model.dart';
import 'package:gradia/features/splash/data/repos/refresh_token_repo.dart';

part 'refresh_token_cubit.freezed.dart';
part 'refresh_token_state.dart';

class RefreshTokenCubit extends Cubit<RefreshTokenState> {
  final RefreshTokenRepo _repo;

  RefreshTokenCubit(this._repo) : super(RefreshTokenState.loading()) {
    checkForRefreshToken();
  }

  Future<void> checkForRefreshToken() async {
    UserTokenModel? token = HiveHelper.token;
    String deviceId = await DeviceFingerprintHelper.getDeviceFingerprint();

    if (token == null) {
      Future.delayed(1.sec, () => emit(RefreshTokenState.success()));
    } else {
      RefreshTokenRequestModel request = RefreshTokenRequestModel(deviceId: deviceId, refreshToken: token.refreshToken);
      ApiResult<RefreshTokenResponseModel> response = await _repo.refreshToken(request);
      response.when(
        success: (data) {
          HiveHelper.saveToken(UserTokenModel(refreshToken: token.refreshToken, accessToken: data.accessToken)).then((_) => Future.delayed(1.sec, () => emit(RefreshTokenState.success())));
        },
        failure: (message) {
          emit(RefreshTokenState.failure(message.toString()));
        },
      );
    }
  }
}
