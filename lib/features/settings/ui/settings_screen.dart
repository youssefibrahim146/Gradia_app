import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/settings/data/models/setting_model.dart';
import 'package:gradia/features/settings/logic/setting_language_cubit/setting_language_cubit.dart';
import 'package:gradia/features/settings/ui/widgets/setting_item_widget.dart';
import 'package:gradia/features/settings/ui/widgets/setting_section_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          AuthBackgroundWidget(withImage: false),
          SafeArea(
            child: SingleChildScrollView(
              padding: 16.allEdgeInsets,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DefaultAppBar(),
                  25.verticalGap,
                  SettingSectionWidget(
                    children: [
                      SettingItemWidget(onTap: () => context.toNamed(Routes.profile), icon: AppAssets.profile, title: "profile".tr()),
                      SettingItemWidget(onTap: () {}, icon: AppAssets.wishlist, title: "wishlist".tr()),
                      SettingItemWidget(onTap: () {}, withDivider: false, icon: AppAssets.payment, title: AppStrings.paymentsMethods),
                    ],
                  ),
                  16.verticalGap,
                  SettingSectionWidget(
                    children: [
                      BlocBuilder<SettingLanguageCubit, List>(
                        builder: (context, state) {
                          return SettingItemWidget(
                            icon: AppAssets.language,
                            title: "language".tr(),
                            trailing: InkWell(
                              onTap: () => context.read<SettingLanguageCubit>().changeState(),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: context.primarySecondary, borderRadius: 999.allBorderRadius),
                                child: Row(
                                  children: [
                                    Text(state[0].isEmpty ? context.locale.languageCode : state[0], style: TextStyles.font12Regular.copyWith(color: context.mainWhite)),
                                    4.horizontalGap,
                                    AnimatedRotation(
                                      duration: 250.milSec,
                                      turns: state[1] ? 0.5 : 0,
                                      child: Icon(Icons.expand_more, size: 20, color: context.mainWhite),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            bottomWidget: AnimatedCrossFade(
                              duration: 250.milSec,
                              crossFadeState: state[1] ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                              firstChild: Container(
                                padding: 8.onlyEdgeInsets(bottom: 0),
                                child: Column(
                                  children: context.read<SettingLanguageCubit>().languages.map((lang) {
                                    return InkWell(
                                      onTap: () {
                                        context.setLocale(Locale(lang.code));
                                        context.read<SettingLanguageCubit>().changeState();
                                        context.read<SettingLanguageCubit>().changeLanguage(lang.code);
                                      },
                                      child: Padding(
                                        padding: 8.allEdgeInsets,
                                        child: Row(
                                          children: [
                                            Text(lang.flag, style: TextStyles.font20Light),
                                            12.horizontalGap,
                                            Text(lang.name, style: TextStyles.font16Regular.copyWith(color: context.whiteSecondary)),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              secondChild: 0.squareGap,
                            ),
                          );
                        },
                      ),
                      BlocBuilder<ThemeDataCubit, ThemeMode>(
                        builder: (context, themeMode) {
                          final brightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
                          return SettingItemWidget(
                            withDivider: false,
                            icon: AppAssets.mode,
                            title: "mode".tr(),
                            trailing: Switch(
                              activeThumbColor: context.mainOrange,
                              inactiveThumbColor: context.mainDark,
                              value: HiveHelper.setting?.isDarkMode == null ? (brightness == Brightness.dark ? true : false) : themeMode == ThemeMode.dark,
                              onChanged: (value) {
                                SettingModel updated = SettingModel(isDarkMode: value);
                                HiveHelper.saveSetting(updated);
                                context.read<ThemeDataCubit>().toggleTheme();
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  16.verticalGap,
                  SettingSectionWidget(
                    children: [SettingItemWidget(onTap: () => context.toNamed(Routes.about), withDivider: false, icon: AppAssets.about, title: "aboutGradia".tr())],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
