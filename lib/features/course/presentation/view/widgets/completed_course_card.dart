import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class CompletedCourseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int scoreLeft;
  final int scoreRight;
  final String imagePath;

  const CompletedCourseCard({Key? key, required this.title, required this.subtitle, required this.scoreLeft, required this.scoreRight, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.toNamed(Routes.courseMaterials);
      },
      child: Container(
        height: 61,
        decoration: BoxDecoration(color: ColorsManager.secondary, borderRadius: BorderRadius.circular(10)),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Container(
              height: 61,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(borderRadius: BorderRadius.circular(8), child: buildImage()),
            ),
            12.horizontalGap,

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
                        6.verticalGap,
                        Text(subtitle, style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
                      ],
                    ),
                  ),
                  8.horizontalGap,
                  Text(
                    'View Certificate',
                    style: TextStyles.font12Bold.copyWith(fontWeight: FontWeight.w600, color: ColorsManager.primary),
                  ),
                ],
              ),
            ),

            12.horizontalGap,

            Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(AppAssets.ellipse),
                Center(
                  child: Text('$scoreLeft/$scoreRight', style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildImage() {
    try {
      final file = File(imagePath);
      if (file.existsSync()) {
        return Image.file(file, fit: BoxFit.cover);
      }
    } catch (e) {}
    return Container();
  }
}
