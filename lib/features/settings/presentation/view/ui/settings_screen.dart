import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';

import 'package:gradia/core/widgets/bottom_gradia_app.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
import 'package:gradia/features/settings/presentation/view/widgets/item.dart';
import 'package:gradia/features/settings/presentation/view/widgets/item_with_arrow.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.margin,
              HeaderGradiaApp(),
              36.margin,
              Item(icon: AssetManager.profile, title: AppStrings.profile),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(icon: AssetManager.wishlist, title: AppStrings.wishlist),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              ItemWithArrow(
                icon: AssetManager.language,
                title: AppStrings.language,
                value: AppStrings.english,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              ItemWithArrow(
                icon: AssetManager.mode,
                title: AppStrings.mode,
                value: context.watch<ThemeCubit>().isDarkMode
                    ? AppStrings.light
                    : AppStrings.dark,
                onTap: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(
                icon: AssetManager.payment,
                title: AppStrings.paymentsMethods,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(
                icon: AssetManager.about,
                title: AppStrings.aboutGradiaApp,
                onTap: () {
                  context.pushNamed(StringRoute.about);
                },
              ),

              180.margin,

              BottomGradiaApp(),
              12.margin,
            ],
          ),
        ),
      ),
    );
  }
}
