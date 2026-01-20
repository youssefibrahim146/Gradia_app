import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/router/route.dart';
import 'package:gradia/core/shared/logic/user_cubit/user_cubit.dart';
import 'package:gradia/core/theming/app_themes.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';
import 'package:gradia/features/settings/data/models/setting_model.dart';

class GradiaApp extends StatelessWidget {
  const GradiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (HiveHelper.setting == null) {
        SettingModel setting = SettingModel(isDarkMode: null);
        await HiveHelper.saveSetting(setting);
      }
    });
    ThemeMode themeMode = HiveHelper.setting?.isDarkMode == null
        ? ThemeMode.system
        : HiveHelper.setting!.isDarkMode!
        ? ThemeMode.dark
        : ThemeMode.light;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => UserCubit()),
        BlocProvider(create: (context) => ThemeDataCubit(themeMode)..setTheme(themeMode)),
      ],
      child: BlocBuilder<ThemeDataCubit, ThemeMode>(
        builder: (_, themeMode) {
          return NavkitMaterialApp.onGenerateRoute(
            title: "Gradia",
            themeMode: themeMode,
            locale: context.locale,
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            debugShowCheckedModeBanner: false,
            generatedRoutes: AppRoutes.navKitRoutes,
            supportedLocales: context.supportedLocales,
            generatedFailureRoute: AppRoutes.navKitFailureRoute,
            localizationsDelegates: context.localizationDelegates,
          );
        },
      ),
    );
  }
}
