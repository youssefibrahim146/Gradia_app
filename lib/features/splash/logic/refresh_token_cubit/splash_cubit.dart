import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/helpers/device_fingerprint_healper.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:gradia/features/splash/data/models/refresh_token_request_model.dart';
import 'package:gradia/features/splash/data/models/refresh_token_response_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_model.dart';
import 'package:gradia/features/splash/data/repos/splash_repo.dart';

part 'splash_cubit.freezed.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final SplashRepo _repo;

  SplashCubit(this._repo) : super(SplashState.loading()) {
    checkForRefreshToken();
  }

  Future<void> checkForRefreshToken() async {
    UserTokenModel? token = HiveHelper.token;
    String deviceId = await DeviceFingerprintHelper.getDeviceFingerprint();

    if (token == null) {
      Future.delayed(1.sec, () => emit(SplashState.success()));
    } else {
      RefreshTokenRequestModel request = RefreshTokenRequestModel(deviceId: deviceId, refreshToken: token.refreshToken);
      ApiResult<RefreshTokenResponseModel> response = await _repo.refreshToken(request);
      response.when(
        success: (data) {
          print(data.data.accessToken);
          HiveHelper.saveToken(UserTokenModel(refreshToken: token.refreshToken, accessToken: data.data.accessToken)).then((_) async {
            ApiResult<UserProfileResponseModel> response = await _repo.userProfile();
            response.when(
              success: (data) {
                HiveHelper.saveUser(data.data).then((value) {
                  emit(SplashState.success());
                });
              },
              failure: (message) {
                emit(SplashState.failure(message.toString()));
              },
            );
          });
        },
        failure: (message) {
          emit(SplashState.failure(message.toString()));
        },
      );
    }
  }
}
