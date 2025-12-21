import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/theming/app_theme.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';
import 'package:gradia/core/theming/cubit/theme_state.dart';

class GradiaApp extends StatelessWidget {
  const GradiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final themeCubit = context.read<ThemeCubit>();
        final themeMode = state is ThemeChanged
            ? state.themeMode
            : themeCubit.currentTheme;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeMode,
          initialRoute: StringRoute.splash,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        );
      },
    );
  }
}
