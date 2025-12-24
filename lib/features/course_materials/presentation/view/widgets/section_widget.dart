import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/features/course_materials/presentation/view/widgets/lecture_card.dart';

class SectionWidget extends StatelessWidget {
  final List<LectureCard> lectures;

  const SectionWidget({super.key, required this.lectures});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.toNamed(Routes.courseRecordedVideoScreen);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            8.verticalGap,
            ...lectures.map((e) => Padding(padding: const EdgeInsets.only(bottom: 12), child: e)),
          ],
        ),
      ),
    );
  }
}
