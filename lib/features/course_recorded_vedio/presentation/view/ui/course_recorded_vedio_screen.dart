import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter_svg/svg.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
import 'package:gradia/features/course_recorded_vedio/presentation/view/widgets/action_card_widgets.dart';
import 'package:gradia/features/course_recorded_vedio/presentation/view/widgets/material_item_widget.dart';
import 'package:video_player/video_player.dart';

class CourseRecordedVedioScreen extends StatefulWidget {
  const CourseRecordedVedioScreen({super.key});

  @override
  State<CourseRecordedVedioScreen> createState() =>
      _CourseRecordedVedioScreenState();
}

class _CourseRecordedVedioScreenState extends State<CourseRecordedVedioScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();

    _videoPlayerController = VideoPlayerController.network(
      'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    );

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
              15.margin,

              Text(
                AppStrings.lecture1IntrotoDS,
                style: TextStyles.font16Bold.copyWith(
                  color: ColorsManager.primary,
                ),
              ),

              18.margin,

              _chewieController == null
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      height: 155,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: ColorsManager.black,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        child: Chewie(controller: _chewieController!),
                      ),
                    ),
              8.margin,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Divider(color: theme.colorScheme.primary),
              ),

              25.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  AppStrings.relatedMaterials,
                  style: TextStyles.font12Bold.copyWith(
                    color: ColorsManager.primary,
                  ),
                ),
              ),
              15.margin,

              MaterialItemWidget(
                icon: AssetManager.docss,
                title: AppStrings.introductiontodatastructuredoc,
              ),
              MaterialItemWidget(
                icon: AssetManager.pdff,
                title: AppStrings.algorithmssamplespdf,
              ),

              30.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  AppStrings.courseReviewQuestions,
                  style: TextStyles.font12Bold.copyWith(
                    color: ColorsManager.primary,
                  ),
                ),
              ),

              15.margin,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ActionCardWidgets(
                    text: AppStrings.reviewRate,
                    icon: AssetManager.ratting,
                  ),
                  ActionCardWidgets(
                    text: AppStrings.question,
                    icon: AssetManager.question,
                  ),
                ],
              ),
              8.margin,
              Align(
                alignment: Alignment.bottomRight,
                child: SvgPicture.asset(AssetManager.helpCenter),
              ),

              40.margin,
            ],
          ),
        ),
      ),
    );
  }
}
