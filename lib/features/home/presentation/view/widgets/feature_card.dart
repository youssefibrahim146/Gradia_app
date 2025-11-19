import 'package:flutter/material.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.label,
    this.addMargin = false,
  });

  final String icon;
  final String label;
  final bool addMargin;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 120,
        width: 350,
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
              if (addMargin) 8.margin,
              Text(
                label,
                style: TextStyles.font15semiBold.copyWith(
                  color: ColorsManager.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
