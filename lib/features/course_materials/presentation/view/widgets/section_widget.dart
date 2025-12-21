import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/features/course_materials/presentation/view/widgets/lecture_card.dart';

class SectionWidget extends StatelessWidget {
  final List<LectureCard> lectures;

  const SectionWidget({super.key, required this.lectures});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(StringRoute.courseRecordedVedioScreen);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            8.margin,
            ...lectures.map(
              (e) =>
                  Padding(padding: const EdgeInsets.only(bottom: 12), child: e),
            ),
          ],
        ),
      ),
    );
  }
}
