import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/features/course_details/data/models/course_recorded_args_model.dart';
import 'package:video_player/video_player.dart';

part 'course_recorded_video_cubit.freezed.dart';
part 'course_recorded_video_state.dart';

class CourseRecordedVideoCubit extends Cubit<CourseRecordedVideoState> {
  final CourseRecordedArgsModel videoData;

  CourseRecordedVideoCubit(this.videoData) : super(CourseRecordedVideoState.loading()) {
    loadVideo();
  }

  ChewieController? chewieController;
  late VideoPlayerController videoController;

  Future<void> loadVideo() async {
    print(videoData.video.video);
    try {
      videoController = VideoPlayerController.networkUrl(Uri.parse(videoData.videoData.url))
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
          emit(CourseRecordedVideoState.success(videoController, chewieController!));
        });
    } catch (e) {
      emit(CourseRecordedVideoState.failure(e.toString()));
    }
  }

  @override
  Future<void> close() {
    videoController.dispose();
    chewieController?.dispose();
    return super.close();
  }
}
