import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class ActionCardWidgets extends StatelessWidget {
  const ActionCardWidgets({Key? key, required this.text, required this.icon})
    : super(key: key);
  final String text;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 145,
          width: 175,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ColorsManager.lightGray8,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(icon),
              4.margin,
              Text(
                text,
                style: TextStyles.font15semiBold.copyWith(
                  color: ColorsManager.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
