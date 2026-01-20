part of 'course_recorded_video_cubit.dart';

@freezed
class CourseRecordedVideoState with _$CourseRecordedVideoState {
  const factory CourseRecordedVideoState.loading() = loading;

  const factory CourseRecordedVideoState.success(VideoPlayerController videoController, ChewieController chewieController) = success;

  const factory CourseRecordedVideoState.failure(String message) = failure;
}
