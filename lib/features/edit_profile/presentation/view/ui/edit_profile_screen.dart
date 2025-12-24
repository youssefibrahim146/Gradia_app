import 'package:flutter/material.dart' hide Title;
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/bottom_profile.dart';
import 'package:gradia/core/shared/widgets/profile_widget.dart';
import 'package:gradia/core/shared/widgets/profile_widgets.dart';
import 'package:gradia/core/shared/widgets/title.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/edit_profile/presentation/view/widgets/drop_widget.dart';
import 'package:gradia/features/edit_profile/presentation/view/widgets/droped_widget.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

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
              16.verticalGap,
              Image.asset(AppAssets.splash, height: 80, width: 130),
              60.verticalGap,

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
                          child: const CircleAvatar(radius: 45, backgroundImage: AssetImage("assets/images/profile.jpg")),
                        ),

                        10.horizontalGap,
                        Text("rawan diaa", style: TextStyles.font18Bold.copyWith(color: ColorsManager.secondary)),
                        80.horizontalGap,
                        BottomProfile(
                          ontap: () {
                            context.toNamed(Routes.profile);
                          },
                          text: AppStrings.save2,
                          icon: AppAssets.save,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [ColorsManager.secondary, ColorsManager.primary], begin: Alignment.topCenter, end: Alignment.bottomRight),
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(110), topRight: Radius.circular(35), bottomLeft: Radius.circular(35), bottomRight: Radius.circular(35)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        50.verticalGap,

                        ProfileWidgets(icon: AppAssets.faculty, text: "Faculty of Computers & Artificial Intelligence"),
                        10.verticalGap,

                        ProfileWidgets(icon: AppAssets.id, text: "Student ID: SA21QB4"),

                        35.verticalGap,

                        const Title(text: "University"),
                        8.verticalGap,
                        DropWidget(
                          child: Row(
                            children: [
                              Image.asset(AppAssets.aou),
                              8.horizontalGap,
                              Expanded(
                                child: Text("Arab Open University | الجامعة العربية المفتوحة (AOU)", style: TextStyles.font14Bold.copyWith(color: ColorsManager.white)),
                              ),
                              SvgPicture.asset(AppAssets.arrowTop),
                            ],
                          ),
                        ),

                        25.verticalGap,
                        const Title(text: "Specialization"),
                        8.verticalGap,

                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: DropedWidget(
                            width: 260,

                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),

                                        decoration: BoxDecoration(
                                          color: ColorsManager.secondary,
                                          border: Border.all(color: ColorsManager.secondary),
                                          borderRadius: BorderRadius.circular(60),
                                        ),
                                        child: Text("Computer science & information technology", style: TextStyles.font8SemiBold.copyWith(color: ColorsManager.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                SvgPicture.asset(AppAssets.arrowTop),
                              ],
                            ),
                          ),
                        ),

                        25.verticalGap,

                        const Title(text: "Academic Year"),
                        8.verticalGap,

                        Padding(
                          padding: const EdgeInsets.only(left: 66),
                          child: DropedWidget(
                            width: 146,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),

                                        decoration: BoxDecoration(
                                          color: ColorsManager.secondary,
                                          border: Border.all(color: ColorsManager.secondary),
                                          borderRadius: BorderRadius.circular(60),
                                        ),

                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 20, right: 20),
                                          child: Text("Level 4", style: TextStyles.font10SemiBold.copyWith(color: ColorsManager.primary)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SvgPicture.asset(AppAssets.arrowTop),
                              ],
                            ),
                          ),
                        ),

                        25.verticalGap,
                        const Title(text: "Group"),
                        8.verticalGap,

                        Padding(
                          padding: const EdgeInsets.only(left: 66),
                          child: DropedWidget(
                            width: 110,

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
                                          border: Border.all(color: ColorsManager.secondary),
                                          borderRadius: BorderRadius.circular(60),
                                        ),

                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 20),
                                          child: Text("5", style: TextStyles.font10SemiBold.copyWith(color: ColorsManager.primary)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                4.horizontalGap,
                                SvgPicture.asset(AppAssets.arrowTop),
                              ],
                            ),
                          ),
                        ),
                        35.verticalGap,
                        ProfileWidget(),
                        45.verticalGap,
                      ],
                    ),
                  ),
                ],
              ),

              40.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}
