import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';

import 'package:gradia/core/network/end_points.dart';
import 'package:gradia/features/course/data/model/course_model.dart';

class CourseRepo {
  final ApiConsumer api;

  CourseRepo({required this.api});

  Future<CourseModel> getCourse() async {
    try {
      final response = await api.get(EndPoint.payedCourses);

      return CourseModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
