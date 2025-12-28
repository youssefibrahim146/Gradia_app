import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/splash/logic/refresh_token_cubit/splash_cubit.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          state.whenOrNull(
            success: () => HiveHelper.token == null
                ? context.replaceWithNamed(Routes.onBoarding)
                : context.replaceWithNamed(Routes.home),
          );
        },
        child: Center(
          child: Hero(
            tag: "splashLogo",
            child: Image.asset(
              AppAssets.splash,
              width: 85.percentOf(context.screenWidth),
            ),
          ),
        ),
      ),
    );
  }
}
