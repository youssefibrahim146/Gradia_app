import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class ExploreCoursesDetailsDashedDivider extends StatelessWidget {
  final int count;

  const ExploreCoursesDetailsDashedDivider(this.count, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        return Row(
          children: [
            SizedBox(
              width: 0.8.percentOf(context.screenWidth),
              child: Divider(height: 32, color: context.whiteSecondary.withAlpha(200)),
            ),
            if (index != count - 1) 0.4.percentOf(context.screenWidth).horizontalGap,
          ],
        );
      }),
    );
  }
}
