import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/shared/widgets/text_button_hint.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/explore_courses/logic/explore_courses_cubit/explore_courses_cubit.dart';
import 'package:gradia/features/explore_courses/ui/widgets/explore_courses_widgets.dart';

class ExploreCoursesScreen extends StatelessWidget {
  const ExploreCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Text(AppStrings.offeredCourses, style: TextStyles.font20Bold.copyWith(color: context.whiteSecondary)),
              5.verticalGap,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary, width: 2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          15.horizontalGap,
                          SvgPicture.asset(AppAssets.search1),
                          5.horizontalGap,
                          Text(
                            AppStrings.searchHere,
                            style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.w300, color: AppColors.lightGray17),
                          ),
                        ],
                      ),
                    ),
                    8.horizontalGap,
                    SvgPicture.asset(AppAssets.listsearch),
                  ],
                ),
              ),
              8.verticalGap,
              BlocBuilder<ExploreCoursesCubit, ExploreCoursesState>(
                builder: (context, state) {
                  return state.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    failure: (message) => Center(child: Text(message)),
                    success: (model) {
                      final courses = model.data;

                      return GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 15,
                        childAspectRatio: 0.85,
                        children: List.generate(courses.length, (index) {
                          final course = courses[index];
                          return ExploreCoursesWidgets(course: course);
                        }),
                      );
                    },
                  );
                },
              ),
              16.verticalGap,
              Center(
                child: Text("inCaseIfYouAlreadyBuyCoursesAndNotShownHere".tr(), style: TextStyles.font12Medium.copyWith(color: context.mainOrange)),
              ),
              TextButtonHint(withTag: false, hint: "toHelpCenter".tr(), link: "technicalSupport".tr(), linkColor: context.mainOrange, onLinkTap: () => context.toNamed(Routes.verifyAccount)),
            ],
          ),
        ),
      ),
    );
  }
}
