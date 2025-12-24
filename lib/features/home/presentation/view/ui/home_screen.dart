import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';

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
                  25.margin,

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

                  25.margin,

                  BannerHome(),
                  10.margin,

                  FeatureCard(
                    ontap: () {
                      context.pushNamed(StringRoute.errorShowCoursesScreen);
                    },
                    icon: AssetManager.onlineLearning,
                    label: AppStrings.myCourses,
                    addMargin: true,
                  ),
                  10.margin,
                  FeatureCard(
                    ontap: () {
                      context.pushNamed(StringRoute.exploreCourses);
                    },
                    icon: AssetManager.book,
                    label: AppStrings.exploreCourses,
                  ),
                  10.margin,
                  FeatureCard(
                    ontap: () {
                      context.pushNamed(StringRoute.certificate);
                    },
                    icon: AssetManager.certificate,
                    label: AppStrings.certificates,
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: SvgPicture.asset(AssetManager.helpCenter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
