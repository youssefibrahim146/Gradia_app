import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/wish_list/logic/wish_list_cubit/wish_list_cubit.dart';
import 'package:gradia/features/wish_list/ui/widgets/wish_list_widget.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Center(
                child: Text(AppStrings.wishlistedCourses, style: TextStyles.font20Bold.copyWith(color: context.whiteSecondary)),
              ),
              16.verticalGap,
              BlocBuilder<WishListCubit, WishListState>(
                builder: (context, state) {
                  return state.when(
                    loading: () => context.isDark ? 25.darkLoading : 25.lightLoading,
                    success: (courses) {
                      return courses.isNotEmpty
                          ? ListView.separated(
                              shrinkWrap: true,
                              itemCount: courses.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (_, int index) {
                                CourseResponseDataCourseModel course = courses[index];
                                return WishListWidget(course);
                              },
                              separatorBuilder: (_, __) {
                                return 12.verticalGap;
                              },
                            )
                          : Image.asset(AppAssets.noCoursesFound, height: (context.screenHeight - 250));
                    },
                    failure: (_) => Text("noCoursesFound".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
