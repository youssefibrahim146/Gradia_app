import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class LectureCard extends StatelessWidget {
  final String title;
  final String duration;
  final bool locked;

  const LectureCard({super.key, required this.title, required this.duration, required this.locked});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(color: ColorsManager.lightGray8, borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Container(
                width: 120,
                height: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
                ),
              ),
            ),

            4.horizontalGap,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.verticalGap,
                  Text(title, style: TextStyles.font10Bold.copyWith(color: ColorsManager.black)),
                  2.verticalGap,

                  Text(duration, style: TextStyles.font8Regular.copyWith(color: ColorsManager.lightGray9)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Include", style: TextStyles.font8Bold.copyWith(color: ColorsManager.black)),
                      Padding(padding: const EdgeInsets.only(top: 4, right: 4), child: SvgPicture.asset(AppAssets.lockOpen)),
                    ],
                  ),

                  2.verticalGap,

                  Row(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(AppAssets.docs),
                          4.horizontalGap,
                          Text("3 Doc.", style: TextStyles.font6Regular.copyWith(color: ColorsManager.lightGray10)),
                        ],
                      ),

                      2.horizontalGap,

                      Row(
                        children: [
                          SvgPicture.asset(AppAssets.linkk),
                          4.horizontalGap,
                          Text("5 external links", style: TextStyles.font6Regular.copyWith(color: ColorsManager.lightGray10)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
