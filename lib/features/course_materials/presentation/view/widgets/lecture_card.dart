import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class LectureCard extends StatelessWidget {
  final String title;
  final String duration;
  final bool locked;

  const LectureCard({
    super.key,
    required this.title,
    required this.duration,
    required this.locked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: ColorsManager.lightGray8,
        borderRadius: BorderRadius.circular(22),
      ),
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
                  gradient: const LinearGradient(
                    colors: [ColorsManager.primary, ColorsManager.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),

            4.margin,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.margin,
                  Text(
                    title,
                    style: TextStyles.font10Bold.copyWith(
                      color: ColorsManager.black,
                    ),
                  ),
                  2.margin,

                  Text(
                    duration,
                    style: TextStyles.font10regular.copyWith(
                      color: ColorsManager.lightGray9,
                      fontSize: 8,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Include",
                        style: TextStyles.font10Bold.copyWith(
                          color: ColorsManager.black,
                          fontSize: 8,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 4, right: 4),
                        child: SvgPicture.asset(AssetManager.lockOpen),
                      ),
                    ],
                  ),

                  2.margin,

                  Row(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(AssetManager.docs),
                          4.margin,
                          Text(
                            "3 Doc.",
                            style: TextStyles.font10regular.copyWith(
                              fontSize: 6,
                              color: ColorsManager.lightGray10,
                            ),
                          ),
                        ],
                      ),

                      2.margin,

                      Row(
                        children: [
                          SvgPicture.asset(AssetManager.linkk),
                          4.margin,
                          Text(
                            "5 external links",
                            style: TextStyles.font10regular.copyWith(
                              fontSize: 6,
                              color: ColorsManager.lightGray10,
                            ),
                          ),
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
