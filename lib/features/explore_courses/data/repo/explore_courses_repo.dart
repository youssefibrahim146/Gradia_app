import 'package:gradia/core/errors/exceptions.dart';
import 'package:gradia/core/network/api_consumer.dart';
import 'package:gradia/core/network/end_ponits.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';



class ExploreCoursesRepo {
  final ApiConsumer api;

  ExploreCoursesRepo({required this.api});


  Future<ExploreCoursesModel> getCourses() async {
    try {
      final response = await api.get(EndPoint.exploreCourse);

      return ExploreCoursesModel.fromJson(response);
    } on ServerException catch (e) {
      throw Exception(e.errModel.message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}