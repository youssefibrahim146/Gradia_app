import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class MaterialItemWidget extends StatelessWidget {
  const MaterialItemWidget({Key? key, required this.icon, required this.title})
    : super(key: key);
  final String icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: ColorsManager.lightGray8,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SvgPicture.asset(icon),
              15.margin,
              Expanded(
                child: Text(
                  title,
                  style: TextStyles.font12regular.copyWith(
                    color: ColorsManager.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
