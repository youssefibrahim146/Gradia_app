// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_numkit/flutter_numkit.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:gradia/core/shared/widgets/default_app_bar.dart';
// import 'package:gradia/core/theming/app_colors.dart';
// import 'package:gradia/core/theming/text_styles.dart';
// import 'package:gradia/core/utils/constants/app_assets.dart';
// import 'package:gradia/core/utils/constants/app_strings.dart';
// import 'package:gradia/features/course_recorded_video/ui/widgets/action_card_widgets.dart';
// import 'package:gradia/features/course_recorded_video/ui/widgets/material_item_widget.dart';
// import 'package:video_player/video_player.dart';
//
// class CourseRecordedVideoScreen extends StatefulWidget {
//   const CourseRecordedVideoScreen({super.key});
//
//   @override
//   State<CourseRecordedVideoScreen> createState() => _CourseRecordedVideoScreenState();
// }
//
// class _CourseRecordedVideoScreenState extends State<CourseRecordedVideoScreen> {
//   late VideoPlayerController _videoPlayerController;
//   ChewieController? _chewieController;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _videoPlayerController = VideoPlayerController.network('https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4');
//
//     _videoPlayerController.initialize().then((_) {
//       setState(() {
//         _chewieController = ChewieController(
//           videoPlayerController: _videoPlayerController,
//           autoPlay: false,
//           looping: false,
//           allowMuting: true,
//           allowPlaybackSpeedChanging: true,
//           aspectRatio: _videoPlayerController.value.aspectRatio,
//         );
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _videoPlayerController.dispose();
//     _chewieController?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: 16.allEdgeInsets,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               DefaultAppBar(),
//               25.verticalGap,
//               Text("", style: TextStyles.font16Bold.copyWith(color: AppColors.primary)),
//               18.verticalGap,
//               _chewieController == null
//                   ? const Center(child: CircularProgressIndicator())
//                   : Container(
//                       height: 155,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//                         color: AppColors.black,
//                       ),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//                         child: Chewie(controller: _chewieController!),
//                       ),
//                     ),
//               8.verticalGap,
//
//               // Padding(
//               //   padding: const EdgeInsets.symmetric(horizontal: 50),
//               //   child: Divider(color: theme.colorScheme.primary),
//               // ),
//               25.verticalGap,
//
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Text(AppStrings.relatedMaterials, style: TextStyles.font12Bold.copyWith(color: AppColors.primary)),
//               ),
//               15.verticalGap,
//
//               MaterialItemWidget(icon: AppAssets.docss, title: AppStrings.introductiontodatastructuredoc),
//               MaterialItemWidget(icon: AppAssets.pdff, title: AppStrings.algorithmssamplespdf),
//
//               30.verticalGap,
//
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Text(AppStrings.courseReviewQuestions, style: TextStyles.font12Bold.copyWith(color: AppColors.primary)),
//               ),
//
//               15.verticalGap,
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   ActionCardWidgets(text: AppStrings.reviewRate, icon: AppAssets.ratting),
//                   ActionCardWidgets(text: AppStrings.question, icon: AppAssets.question),
//                 ],
//               ),
//               8.verticalGap,
//               Align(alignment: Alignment.bottomRight, child: SvgPicture.asset(AppAssets.helpCenter)),
//
//               40.verticalGap,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:chewie/chewie.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/course_recorded_video/logic/course_recorded_video_cubit/course_recorded_video_cubit.dart';
import 'package:gradia/features/course_recorded_video/ui/widgets/material_item_widget.dart';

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
                            return AspectRatio(
                              aspectRatio: video.value.aspectRatio,
                              child: Chewie(controller: chewie),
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
