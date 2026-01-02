import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/logic/user_cubit/user_cubit.dart';
import 'package:gradia/core/shared/widgets/cached_network_image_widget.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/home/logic/home_banner_cubit/home_banner_cubit.dart';
import 'package:gradia/features/home/logic/home_banners_index_cubit/home_banners_index_cubit.dart';
import 'package:gradia/features/home/ui/widgets/home_main_card_widget.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            children: [
              BlocBuilder<UserCubit, UserProfileResponseDataModel?>(
                builder: (context, user) {
                  return Row(
                    children: [
                      InkWell(
                        onTap: () {
                          context.toNamed(Routes.profile);
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          child: ClipOval(child: CachedNetworkImageWidget(user?.profilePic.url ?? "", size: 50)),
                        ),
                      ),
                      12.horizontalGap,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user?.faculty ?? "", style: TextStyles.font10Bold.copyWith(color: AppColors.lightGray4)),
                          Text(
                            context.locale.languageCode == "ar" ? user?.username.ar ?? "" : user?.username.en ?? "",
                            style: TextStyles.font14Bold.copyWith(color: context.theme.textTheme.bodySmall?.color),
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(AppAssets.idBadge),
                              2.horizontalGap,
                              Text(user?.code ?? "", style: TextStyles.font10Medium.copyWith(color: AppColors.primary)),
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
                  );
                },
              ),
              25.verticalGap,
              BlocBuilder<HomeBannerCubit, HomeBannerState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () {
                      return context.isDark ? 10.percentOf(context.screenWidth).darkLoading : 10.percentOf(context.screenWidth).darkLoading;
                    },
                    success: (banners) {
                      return banners.isEmpty
                          ? 0.squareGap
                          : Column(
                              children: [
                                SizedBox(
                                  child: CarouselSlider(
                                    options: CarouselOptions(
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      enlargeCenterPage: true,
                                      autoPlayInterval: 5.sec,
                                      autoPlayAnimationDuration: 1.sec,
                                      onPageChanged: (index, _) => context.read<HomeBannersIndexCubit>().changeIndex(index),
                                    ),
                                    items: banners.map((banner) {
                                      return ClipRRect(
                                        borderRadius: 25.allBorderRadius,
                                        child: CachedNetworkImageWidget(banner.image.url, fit: BoxFit.cover, width: double.infinity, height: 50.percentOf(context.screenWidth)),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                8.verticalGap,
                                BlocBuilder<HomeBannersIndexCubit, int>(
                                  builder: (context, currentIndex) {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: List.generate(banners.length, (index) {
                                        return AnimatedContainer(
                                          height: 8,
                                          duration: 500.milSec,
                                          margin: 2.horizontalEdgeInsets,
                                          width: currentIndex == index ? 16 : 8,
                                          decoration: BoxDecoration(color: currentIndex == index ? context.mainOrange : context.whiteSecondary, borderRadius: 12.allBorderRadius),
                                        );
                                      }),
                                    );
                                  },
                                ),
                              ],
                            ).animate().fade().scale();
                    },
                  );
                },
              ),
              Divider(color: context.mainOrange.withAlpha(200), height: 50, thickness: 2, indent: 15.percentOf(context.screenWidth), endIndent: 15.percentOf(context.screenWidth)),
              HomeMainCardWidget(width: double.infinity, title: "myCourses".tr(), image: AppAssets.onlineLearning, route: Routes.errorShowCoursesScreen),
              16.verticalGap,
              Row(
                children: [
                  Expanded(
                    child: HomeMainCardWidget(title: "exploreCourses".tr(), image: AppAssets.book, route: Routes.exploreCourses),
                  ),
                  16.horizontalGap,
                  Expanded(
                    child: HomeMainCardWidget(title: "certificates".tr(), image: AppAssets.certificate, route: Routes.certificate),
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
