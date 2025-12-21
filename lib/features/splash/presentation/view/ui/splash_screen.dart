import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/features/splash/presentation/view_model/cubit/splash_cubit.dart';
import 'package:gradia/features/splash/presentation/view_model/cubit/splash_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashCubit>().startAnimation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocConsumer<SplashCubit, SplashState>(
      listener: (context, state) {
        state.whenOrNull(
          navigateToOnboarding: () {
            context.pushReplacementNamed(StringRoute.onBoarding);
          },
        );
      },
      builder: (context, state) {
        double logoPosition = 0;

        state.whenOrNull(
          animateLogo: () {
            logoPosition = -220;
          },
        );

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 2),
                transform: Matrix4.translationValues(0, logoPosition, 0),
                child: Center(
                  child: Image.asset(
                    AssetManager.splash,
                    width: 332,
                    height: 214,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
