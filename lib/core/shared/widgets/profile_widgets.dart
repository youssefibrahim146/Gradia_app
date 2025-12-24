import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class ProfileWidgets extends StatelessWidget {
  const ProfileWidgets({Key? key, required this.icon, required this.text}) : super(key: key);
  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(60),
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon),
            6.horizontalGap,
            Expanded(
              child: Text(text, style: TextStyles.font8Regular.copyWith(color: ColorsManager.white)),
            ),
          ],
        ),
      ),
    );
  }
}
