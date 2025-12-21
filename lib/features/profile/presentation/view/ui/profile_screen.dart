import 'package:flutter/material.dart' hide Title;
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_profile.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';

import 'package:gradia/core/widgets/profile_widget.dart';
import 'package:gradia/core/widgets/profile_widgets.dart';
import 'package:gradia/core/widgets/title.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.margin,
              HeaderGradiaApp(),
              60.margin,

              Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -75,
                    left: -20,

                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: const CircleAvatar(
                            radius: 45,
                            backgroundImage: AssetImage(
                              "assets/images/profile.jpg",
                            ),
                          ),
                        ),
                        10.margin,
                        Text(
                          "rawan diaa",
                          style: TextStyles.font18Bold.copyWith(
                            color: ColorsManager.secondary,
                          ),
                        ),
                        80.margin,
                        BottomProfile(
                          ontap: () {
                            context.pushNamed(StringRoute.profilEdit);
                          },
                          text: AppStrings.edit,
                          icon: AssetManager.edit,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          ColorsManager.secondary,
                          ColorsManager.primary,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(110),
                        topRight: Radius.circular(35),
                        bottomLeft: Radius.circular(35),
                        bottomRight: Radius.circular(35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        50.margin,

                        ProfileWidgets(
                          icon: AssetManager.faculty,
                          text:
                              "Faculty of Computers & Artificial Intelligence",
                        ),
                        10.margin,

                        ProfileWidgets(
                          icon: AssetManager.id,
                          text: "Student ID: SA21QB4",
                        ),

                        35.margin,

                        const Title(text: "University"),
                        8.margin,

                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            children: [
                              Image.asset(AssetManager.aou),
                              8.margin,
                              Expanded(
                                child: Text(
                                  "Arab Open University | الجامعة العربية المفتوحة (AOU)",
                                  style: TextStyles.font14Bold.copyWith(
                                    color: ColorsManager.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        25.margin,
                        const Title(text: "Specialization"),
                        8.margin,

                        Padding(
                          padding: const EdgeInsets.only(left: 66),
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),

                                      decoration: BoxDecoration(
                                        color: ColorsManager.secondary,
                                        border: Border.all(
                                          color: ColorsManager.secondary,
                                        ),
                                        borderRadius: BorderRadius.circular(60),
                                      ),
                                      child: Text(
                                        "Computer science & information technology",
                                        style: TextStyles.font18SemiBold
                                            .copyWith(
                                              color: ColorsManager.primary,
                                              fontSize: 8,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        25.margin,

                        const Title(text: "Academic Year"),
                        8.margin,

                        Padding(
                          padding: const EdgeInsets.only(left: 110),
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),

                                      decoration: BoxDecoration(
                                        color: ColorsManager.secondary,
                                        border: Border.all(
                                          color: ColorsManager.secondary,
                                        ),
                                        borderRadius: BorderRadius.circular(60),
                                      ),

                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20,
                                          right: 20,
                                        ),
                                        child: Text(
                                          "Level 4",
                                          style: TextStyles.font18SemiBold
                                              .copyWith(
                                                color: ColorsManager.primary,
                                                fontSize: 10,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        25.margin,
                        Title(text: 'Group'),
                        8.margin,

                        Padding(
                          padding: const EdgeInsets.only(left: 125),

                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      width: 67,
                                      decoration: BoxDecoration(
                                        color: ColorsManager.secondary,
                                        border: Border.all(
                                          color: ColorsManager.secondary,
                                        ),
                                        borderRadius: BorderRadius.circular(60),
                                      ),

                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 20,
                                        ),
                                        child: Text(
                                          "5",
                                          style: TextStyles.font18SemiBold
                                              .copyWith(
                                                color: ColorsManager.primary,
                                                fontSize: 10,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        35.margin,
                        ProfileWidget(),
                        45.margin,
                      ],
                    ),
                  ),
                ],
              ),

              40.margin,
            ],
          ),
        ),
      ),
    );
  }
}
