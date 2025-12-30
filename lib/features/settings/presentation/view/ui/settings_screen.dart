import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/bottom_gradia_app.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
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
              16.verticalGap,
              HeaderGradiaApp(),
              36.verticalGap,
              Item(
                icon: AppAssets.profile,
                title: AppStrings.profile,
                onTap: () {
                  context.toNamed(Routes.profile);
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(icon: AppAssets.wishlist, title: AppStrings.wishlist),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              ItemWithArrow(
                icon: AppAssets.language,
                title: AppStrings.language,
                value: AppStrings.english,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              // ItemWithArrow(
              //   icon: AppAssets.mode,
              //   title: AppStrings.mode,
              //   value: context.watch<ThemeCubit>().isDarkMode ? AppStrings.light : AppStrings.dark,
              //   onTap: () {
              //     context.read<ThemeCubit>().toggleTheme();
              //   },
              // ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(icon: AppAssets.payment, title: AppStrings.paymentsMethods),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.secondary),
              ),

              Item(
                icon: AppAssets.about,
                title: AppStrings.aboutGradiaApp,
                onTap: () {
                  context.toNamed(Routes.about);
                },
              ),

              180.verticalGap,

              BottomGradiaApp(),
              12.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}
