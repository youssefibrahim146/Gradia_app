import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class CourseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool showBadge;

  const CourseCard({Key? key, required this.title, required this.subtitle, required this.imagePath, this.showBadge = true}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.toNamed(Routes.courseMaterials);
      },
      child: Container(
        height: 61,
        width: 360,
        decoration: BoxDecoration(color: ColorsManager.secondary, borderRadius: BorderRadius.circular(5)),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(5),
              ),
              alignment: Alignment.center,
              child: ClipRRect(borderRadius: BorderRadius.circular(6), child: buildImage()),
            ),
            12.horizontalGap,
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
                  4.verticalGap,
                  Text(subtitle, style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
                ],
              ),
            ),

            if (showBadge)
              Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(AppAssets.ellipse),
                  Text('4/4', style: TextStyles.font12Medium.copyWith(color: ColorsManager.white)),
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

    return Container(color: Colors.transparent);
  }
}
