import 'package:chewie/chewie.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/dependency_injection/dependency_injection.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_cubit/course_recorded_video_cubit.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_watermark_cubit/course_recorded_video_watermark_cubit.dart';
import 'package:gradia/features/course_recorded_video/ui/widgets/material_item_widget.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class CourseRecordedVideoScreen extends StatelessWidget {
  const CourseRecordedVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CourseRecordedVideoCubit cubit = context.read<CourseRecordedVideoCubit>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Text("${context.isArabic ? cubit.videoData.video.name.ar : cubit.videoData.video.name.en} ${"details".tr()}", style: TextStyles.font20ExtraBold.copyWith(color: context.whiteSecondary)),
              12.verticalGap,
              BlocBuilder<CourseRecordedVideoCubit, CourseRecordedVideoState>(
                builder: (context, state) {
                  return Container(
                    width: double.infinity,
                    padding: state.maybeWhen(orElse: () => 16.allEdgeInsets, success: (_, _) => null),
                    decoration: BoxDecoration(
                      borderRadius: 12.allBorderRadius,
                      border: Border.all(color: context.whiteSecondary, width: 2),
                    ),
                    child: ClipRRect(
                      borderRadius: 10.allBorderRadius,
                      child: AnimatedSize(
                        duration: 500.milSec,
                        child: state.when(
                          loading: () => context.isDark ? 18.darkLoading : 18.lightLoading,
                          failure: (_) => Icon(Icons.warning_amber_rounded, color: context.mainOrange, size: 24),
                          success: (video, chewie) {
                            return BlocBuilder<CourseRecordedVideoWatermarkCubit, Alignment>(
                              builder: (context, alignment) {
                                return AspectRatio(
                                  aspectRatio: video.value.aspectRatio,
                                  child: Chewie(
                                    controller: chewie.copyWith(
                                      overlay: LayoutBuilder(
                                        builder: (context, constraints) {
                                          return SizedBox(
                                            width: constraints.maxWidth,
                                            height: constraints.maxHeight,
                                            child: BlocProvider(
                                              create: (context) => DependencyInjection.getIt<CourseRecordedVideoWatermarkCubit>(),
                                              child: BlocBuilder<CourseRecordedVideoWatermarkCubit, Alignment>(
                                                builder: (context, alignment) {
                                                  UserProfileResponseDataModel user = HiveHelper.user!;
                                                  return Opacity(
                                                    opacity: 0.4,
                                                    child: AnimatedAlign(
                                                      duration: 1.sec,
                                                      alignment: alignment,
                                                      child: Padding(
                                                        padding: 12.allEdgeInsets,
                                                        child: Column(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Image.asset(context.isDark ? AppAssets.logoDark : AppAssets.logoLight, width: 15.percentOf(context.screenWidth)),
                                                            Text(user.code, style: TextStyles.font10Medium.copyWith(color: context.mainOrange)),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
              25.verticalGap,
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: cubit.videoData.materialsData.data.count,
                itemBuilder: (_, int index) {
                  return MaterialItemWidget(index + 1);
                },
                separatorBuilder: (_, __) {
                  return 10.verticalGap;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
