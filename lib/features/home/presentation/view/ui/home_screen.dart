import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/home/presentation/view/widgets/banner_home.dart';
import 'package:gradia/features/home/presentation/view/widgets/feature_card.dart';
import 'package:gradia/features/home/presentation/view/widgets/header_home_widgets.dart';
import 'package:gradia/features/home/presentation/view/widgets/tab_Item_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HeaderHomeWidgets(),
                  25.verticalGap,

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TabItemWidget(
                        title: AppStrings.home,
                        isActive: true,
                      ),
                      const TabItemWidget(
                        title: AppStrings.events,
                        isActive: false,
                      ),
                      const TabItemWidget(
                        title: AppStrings.messagesInbox,
                        isActive: false,
                      ),
                    ],
                  ),

                  25.verticalGap,

                  BannerHome(),
                  10.verticalGap,

                  FeatureCard(
                    ontap: () {
                      context.toNamed(Routes.course);
                    },
                    icon: AppAssets.onlineLearning,
                    label: AppStrings.myCourses,
                    addMargin: true,
                  ),
                  10.verticalGap,
                  FeatureCard(
                    ontap: () {
                      context.toNamed(Routes.exploreCourses);
                    },
                    icon: AppAssets.book,
                    label: AppStrings.exploreCourses,
                  ),
                  10.verticalGap,
                  FeatureCard(
                    ontap: () {
                      context.toNamed(Routes.certificate);
                    },
                    icon: AppAssets.certificate,
                    label: AppStrings.certificates,
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: SvgPicture.asset(AppAssets.helpCenter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
