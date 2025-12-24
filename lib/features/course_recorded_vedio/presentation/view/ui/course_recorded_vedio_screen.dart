import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/features/course_recorded_vedio/presentation/view/widgets/action_card_widgets.dart';
import 'package:gradia/features/course_recorded_vedio/presentation/view/widgets/material_item_widget.dart';
import 'package:video_player/video_player.dart';

class CourseRecordedVedioScreen extends StatefulWidget {
  const CourseRecordedVedioScreen({super.key});

  @override
  State<CourseRecordedVedioScreen> createState() => _CourseRecordedVedioScreenState();
}

class _CourseRecordedVedioScreenState extends State<CourseRecordedVedioScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();

    _videoPlayerController = VideoPlayerController.network('https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4');

    _videoPlayerController.initialize().then((_) {
      setState(() {
        _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController,
          autoPlay: false,
          looping: false,
          allowMuting: true,
          allowPlaybackSpeedChanging: true,
          aspectRatio: _videoPlayerController.value.aspectRatio,
        );
      });
    });
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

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
              HeaderGradiaApp(),
              15.verticalGap,

              Text(AppStrings.lecture1IntrotoDS, style: TextStyles.font16Bold.copyWith(color: ColorsManager.primary)),

              18.verticalGap,

              _chewieController == null
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      height: 155,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                        color: ColorsManager.black,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                        child: Chewie(controller: _chewieController!),
                      ),
                    ),
              8.verticalGap,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.primary),
              ),

              25.verticalGap,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(AppStrings.relatedMaterials, style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary)),
              ),
              15.verticalGap,

              MaterialItemWidget(icon: AppAssets.docss, title: AppStrings.introductiontodatastructuredoc),
              MaterialItemWidget(icon: AppAssets.pdff, title: AppStrings.algorithmssamplespdf),

              30.verticalGap,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(AppStrings.courseReviewQuestions, style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary)),
              ),

              15.verticalGap,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ActionCardWidgets(text: AppStrings.reviewRate, icon: AppAssets.ratting),
                  ActionCardWidgets(text: AppStrings.question, icon: AppAssets.question),
                ],
              ),
              8.verticalGap,
              Align(alignment: Alignment.bottomRight, child: SvgPicture.asset(AppAssets.helpCenter)),

              40.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}
