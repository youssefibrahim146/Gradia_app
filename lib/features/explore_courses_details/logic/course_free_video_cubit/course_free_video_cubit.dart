import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/explore_courses_details/data/models/explore_course_free_video_model.dart';
import 'package:gradia/features/explore_courses_details/data/repos/explore_courses_details_repo.dart';
import 'package:video_player/video_player.dart';

part 'course_free_video_cubit.freezed.dart';
part 'course_free_video_state.dart';

class CourseFreeVideoCubit extends Cubit<CourseFreeVideoState> {
  final String _courseId;
  final ExploreCoursesDetailsRepo _repo;

  CourseFreeVideoCubit(this._repo, this._courseId) : super(CourseFreeVideoState.loading()) {
    getFreeVideo();
  }

  ChewieController? chewieController;
  late VideoPlayerController videoController;

  Future<void> getFreeVideo() async {
    ApiResult<ExploreCourseFreeVideoModel> result = await _repo.getFreeVideos(_courseId);
    result.when(
      success: (video) => videoController = VideoPlayerController.networkUrl(Uri.parse(video.url))
        ..initialize().then((_) {
          chewieController = ChewieController(
            looping: false,
            autoPlay: false,
            allowMuting: true,
            showOptions: false,
            hideControlsTimer: 2.sec,
            allowPlaybackSpeedChanging: true,
            videoPlayerController: videoController,
            aspectRatio: videoController.value.aspectRatio,
            deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
            deviceOrientationsOnEnterFullScreen: [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
          );

          emit(CourseFreeVideoState.success(video));
        }),
      failure: (message) => emit(CourseFreeVideoState.failure(message)),
    );
  }

  @override
  Future<void> close() {
    videoController.dispose();
    chewieController?.dispose();
    return super.close();
  }
}
