import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/widgets/cached_network_image_widget.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/home/ui/widgets/banner_home.dart';
import 'package:gradia/features/home/ui/widgets/tab_Item_widget.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    UserProfileResponseDataModel user = HiveHelper.user!;
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => context.toNamed(Routes.profile),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                      child: ClipOval(child: CachedNetworkImageWidget(HiveHelper.user!.profilePic.url, size: 50)),
                    ),
                  ),
                  12.horizontalGap,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.faculty, style: TextStyles.font10Bold.copyWith(color: AppColors.lightGray4)),
                      Text(user.username.en, style: TextStyles.font14Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                      Row(
                        children: [
                          SvgPicture.asset(AppAssets.idBadge),
                          2.horizontalGap,
                          Text(user.code, style: TextStyles.font10Medium.copyWith(color: AppColors.primary)),
                        ],
                      ),
                    ],
                  ),
                  1.spacer,
                  InkWell(
                    onTap: () {
                      context.toNamed(Routes.settings);
                    },
                    child: SvgPicture.asset(AppAssets.settings),
                  ),
                ],
              ),
              25.verticalGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TabItemWidget(title: AppStrings.home, isActive: true),
                  TabItemWidget(title: AppStrings.events, isActive: false),
                  TabItemWidget(title: AppStrings.messagesInbox, isActive: false),
                ],
              ),
              25.verticalGap,
              BannerHome(),
              16.verticalGap,
              InkWell(
                onTap: () {
                  context.toNamed(Routes.errorShowCoursesScreen);
                },
                child: Container(
                  width: double.infinity,
                  padding: 16.allEdgeInsets,
                  decoration: BoxDecoration(
                    color: context.secondaryWhite,
                    borderRadius: 25.allBorderRadius,
                    border: Border.all(color: context.mainOrange),
                    boxShadow: [BoxShadow(color: context.mainOrange.withAlpha(100), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: Column(
                    children: [
                      Image.asset(AppAssets.onlineLearning, width: 50, height: 50),
                      16.verticalGap,
                      Text(
                        AppStrings.myCourses,
                        style: TextStyles.font14SemiBold.copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              16.verticalGap,
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        context.toNamed(Routes.exploreCourses);
                      },
                      child: Container(
                        padding: 16.allEdgeInsets,
                        decoration: BoxDecoration(
                          color: context.secondaryWhite,
                          borderRadius: 25.allBorderRadius,
                          border: Border.all(color: context.mainOrange),
                          boxShadow: [BoxShadow(color: context.mainOrange.withAlpha(100), blurRadius: 12, offset: const Offset(0, 4))],
                        ),
                        child: Column(
                          children: [
                            Image.asset(AppAssets.book, width: 50, height: 50),
                            16.verticalGap,
                            Text(
                              AppStrings.exploreCourses,
                              style: TextStyles.font14SemiBold.copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  16.horizontalGap,
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        context.toNamed(Routes.certificate);
                      },
                      child: Container(
                        padding: 16.allEdgeInsets,
                        decoration: BoxDecoration(
                          color: context.secondaryWhite,
                          borderRadius: 25.allBorderRadius,
                          border: Border.all(color: context.mainOrange),
                          boxShadow: [BoxShadow(color: context.mainOrange.withAlpha(100), blurRadius: 12, offset: const Offset(0, 4))],
                        ),
                        child: Column(
                          children: [
                            Image.asset(AppAssets.certificate, width: 50, height: 50),
                            16.verticalGap,
                            Text(
                              AppStrings.certificates,
                              style: TextStyles.font14SemiBold.copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
