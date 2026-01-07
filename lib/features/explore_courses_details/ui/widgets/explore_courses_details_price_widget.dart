import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class ExploreCoursesDetailsPriceWidget extends StatelessWidget {
  final int price;
  final String title;
  final bool isSection;

  const ExploreCoursesDetailsPriceWidget({required this.price, required this.title, this.isSection = false, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 12.allEdgeInsets,
      decoration: BoxDecoration(
        borderRadius: 12.allBorderRadius,
        border: Border.all(color: context.whiteSecondary),
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: "${isSection ? "≈" : ""}$price ",
          style: TextStyles.font14Bold.copyWith(fontWeight: FontWeight.bold, color: context.mainOrange),
          children: [
            TextSpan(
              text: "${"kwd".tr()}\n$title",
              style: TextStyles.font12Bold.copyWith(fontWeight: FontWeight.bold, color: context.whiteSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
