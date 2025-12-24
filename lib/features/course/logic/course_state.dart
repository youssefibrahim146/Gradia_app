import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gradia/features/course/data/model/course_model.dart';

part 'course_state.freezed.dart';

@freezed
class CourseState with _$CourseState {
  const factory CourseState.initial() = _Initial;

  const factory CourseState.loading() = _Loading;

  const factory CourseState.success({required CoursesData course}) = _Success;

  const factory CourseState.error({required String message}) = _Error;
}
