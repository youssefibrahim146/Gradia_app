import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/login/presentation/view/ui/login_screen.dart';
import 'package:gradia/features/onboarding/presentation/view/ui/onboarding_screen.dart';
import 'package:gradia/features/onboarding/presentation/view_model/onboarding_cubit.dart';
import 'package:gradia/features/splash/presentation/view/ui/splash_screen.dart';
import 'package:gradia/features/splash/presentation/view_model/cubit/splash_cubit.dart';

import 'base_routes.dart';
import 'route_string.dart';

class AppRoutes {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case StringRoute.splash:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => SplashCubit(),
            child: const SplashScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.onBoarding:
        return BaseRoute(
          page: BlocProvider(
            create: (context) => OnboardingCubit(),
            child: const OnboardingScreen(),
          ),
          transitionType: RouteTransitionType.fade,
        );
      case StringRoute.login:
        return BaseRoute(
          page: const LoginScreen(),
          transitionType: RouteTransitionType.fade,
        );

      default:
        return _errorPage("Page not found!");
    }
  }

  static BaseRoute _errorPage(String message) {
    return BaseRoute(
      page: Scaffold(body: Center(child: Text(message))),
      transitionType: RouteTransitionType.fade,
    );
  }
}
