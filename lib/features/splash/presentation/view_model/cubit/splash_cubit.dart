import 'package:flutter_bloc/flutter_bloc.dart';
import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState.initial());

  Future<void> startAnimation() async {
    emit(const SplashState.loading());

    emit(const SplashState.animateLogo());

    await Future.delayed(const Duration(seconds: 2));
    emit(const SplashState.navigateToOnboarding());
  }
}
