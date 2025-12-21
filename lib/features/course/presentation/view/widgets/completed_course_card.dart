// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CompletedCourseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int scoreLeft;
  final int scoreRight;
  final String imagePath;

  const CompletedCourseCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.scoreLeft,
    required this.scoreRight,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(StringRoute.courseMaterials);
      },
      child: Container(
        height: 61,
        decoration: BoxDecoration(
          color: ColorsManager.secondary,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Container(
              height: 61,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [ColorsManager.primary, ColorsManager.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: buildImage(),
              ),
            ),
            12.margin,

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyles.font12Medium.copyWith(
                            color: ColorsManager.white,
                          ),
                        ),
                        6.margin,
                        Text(
                          subtitle,
                          style: TextStyles.font12Medium.copyWith(
                            color: ColorsManager.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  8.margin,
                  Text(
                    'View Certificate',
                    style: TextStyles.font12Bold.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.primary,
                    ),
                  ),
                ],
              ),
            ),

            12.margin,

            Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(AssetManager.ellipse),
                Center(
                  child: Text(
                    '$scoreLeft/$scoreRight',
                    style: TextStyles.font12Medium.copyWith(
                      color: ColorsManager.white,
                    ),
                  ),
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
