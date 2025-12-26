import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class ProfileTopCardWidgets extends StatelessWidget {
  final String icon, text;

  const ProfileTopCardWidgets({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 6.onlyEdgeInsets(left: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: 25.allBorderRadius,
        border: Border.all(color: ColorsManager.primary),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [ColorsManager.primary, ColorsManager.secondary]),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(icon, height: 16),
          6.horizontalGap,
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.font8Regular.copyWith(color: ColorsManager.white),
            ),
          ),
        ],
      ),
    );
  }
}
