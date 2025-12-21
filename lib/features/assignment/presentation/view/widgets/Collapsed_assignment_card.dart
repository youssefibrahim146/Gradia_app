import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CollapsedAssignmentCard extends StatelessWidget {
  final String code;
  final String title;
  const CollapsedAssignmentCard({
    super.key,
    required this.code,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorsManager.secondary,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(5),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 69,
                  height: 66,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      colors: [ColorsManager.primary, ColorsManager.secondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                12.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        code,
                        style: TextStyles.font20Medium.copyWith(
                          color: ColorsManager.lightGray7,
                        ),
                      ),

                      Text(
                        title,
                        style: TextStyles.font20Medium.copyWith(
                          color: ColorsManager.lightGray7,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: SvgPicture.asset(AssetManager.arrowLeft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
