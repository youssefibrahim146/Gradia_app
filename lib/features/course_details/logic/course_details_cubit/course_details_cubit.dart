import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/core/network/api_result.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course_details/data/models/section_video_response_model.dart';
import 'package:gradia/features/course_details/data/models/video_material_response_model.dart';
import 'package:gradia/features/course_details/data/repo/course_details_repo.dart';

part 'course_details_cubit.freezed.dart';
part 'course_details_state.dart';

class CourseDetailsCubit extends Cubit<CourseDetailsState> {
  final CourseMaterialsRepo _repo;
  final CourseResponseDataCourseModel _course;

  CourseDetailsCubit(this._repo, this._course) : super(CourseDetailsState.loading()) {
    getCourseData();
  }

  Future<void> getCourseData() async {
    ApiResult<List<List<SectionVideoResponseModel>>> videosResult = await _repo.getSectionVideos(_course);
    videosResult.when(
      success: (videos) async {
        ApiResult<List<List<VideoMaterialResponseModel>>> materialsResult = await _repo.getVideosMaterials(_course);
        materialsResult.when(success: (materials) => emit(CourseDetailsState.success(videos, materials)), failure: (message) => emit(CourseDetailsState.failure(message)));
      },
      failure: (message) => emit(CourseDetailsState.failure(message)),
    );
  }
}
