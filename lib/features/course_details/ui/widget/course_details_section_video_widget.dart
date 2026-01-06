import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_video_model.dart';
import 'package:gradia/features/course_details/data/models/course_recorded_args_model.dart';
import 'package:gradia/features/course_details/data/models/section_video_response_model.dart';
import 'package:gradia/features/course_details/logic/course_details_cubit/course_details_cubit.dart';

class CourseDetailsSectionVideoWidget extends StatelessWidget {
  final int videosIndex, sectionsIndex;
  final CourseResponseDataCourseSectionVideoModel video;

  const CourseDetailsSectionVideoWidget(this.video, {required this.videosIndex, required this.sectionsIndex, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseDetailsCubit, CourseDetailsState>(
      builder: (context, state) {
        return InkWell(
          onTap: () => state.when(
            loading: () => "loadingDataFirst".tr().showToast,
            failure: (_) => "somethingWentWrong".tr().showToast,
            success: (videos, materials) => context.toNamed(
              Routes.courseRecordedVideoScreen,
              args: CourseRecordedArgsModel(video: video, videoData: videos[sectionsIndex][videosIndex], materialsData: materials[sectionsIndex][videosIndex]),
            ),
          ),
          child: Container(
            padding: 8.allEdgeInsets,
            decoration: BoxDecoration(color: context.isDark ? context.mainWhite.withAlpha(50) : context.mainDark.withAlpha(50), borderRadius: 12.allBorderRadius),
            child: Row(
              children: [
                InkWell(
                  onTap: () => "videosCanNotBePlayedHere".tr().showToast,
                  child: Container(
                    width: 24.percentOf(context.screenWidth),
                    height: 15.percentOf(context.screenWidth),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: context.isDark ? context.mainWhite.withAlpha(75) : context.mainDark.withAlpha(75), borderRadius: 12.allBorderRadius),
                    child: state.when(
                      loading: () => 18.darkLoading,
                      failure: (_) => Icon(Icons.warning_amber_rounded, color: context.mainOrange, size: 24),
                      success: (videos, materials) {
                        SectionVideoResponseModel videoData = videos[sectionsIndex][videosIndex];
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            if (videoData.thumbnail != null)
                              ClipRRect(
                                borderRadius: 12.allBorderRadius,
                                child: Image.file(File(videoData.thumbnail!), fit: BoxFit.cover),
                              ),
                            Icon(Icons.play_arrow, color: context.mainWhite, size: 24),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                8.horizontalGap,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(context.locale.languageCode == "ar" ? video.name.ar : video.name.en, style: TextStyles.font14Bold.copyWith(color: context.mainWhite)),
                      2.verticalGap,
                      BlocBuilder<CourseDetailsCubit, CourseDetailsState>(
                        builder: (context, state) {
                          return state.when(
                            loading: () => 12.darkLoading,
                            failure: (_) => Icon(Icons.warning_amber_rounded, color: context.mainOrange, size: 12),
                            success: (videos, materials) {
                              SectionVideoResponseModel videoData = videos[sectionsIndex][videosIndex];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(videoData.duration ?? "00:00", style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                                  4.verticalGap,
                                  if (materials[sectionsIndex][videosIndex].data.urls.isNotEmpty)
                                    Row(
                                      children: [
                                        Icon(Icons.attach_file, color: context.mainWhite, size: 12),
                                        2.horizontalGap,
                                        Expanded(
                                          child: Text(
                                            materials[sectionsIndex][videosIndex].data.urls.map((material) => material.split(".").last.toUpperCase()).join(" - "),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
