import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class FeatureCard extends StatelessWidget {
  const FeatureCard({Key? key, required this.icon, required this.label, this.addMargin = false, required this.ontap}) : super(key: key);

  final String icon;
  final String label;
  final bool addMargin;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Center(
        child: Container(
          height: 115,
          width: 340,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ColorsManager.lightGray5,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: ColorsManager.primary),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(icon),
                if (addMargin) 8.verticalGap,
                Text(
                  label,
                  style: TextStyles.font14SemiBold.copyWith(color: ColorsManager.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
