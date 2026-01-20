import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class MaterialItemWidget extends StatelessWidget {
  final int num;

  const MaterialItemWidget(this.num, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: 12.allEdgeInsets,
          decoration: BoxDecoration(color: AppColors.lightGray8, borderRadius: BorderRadius.circular(10)),
          child: Row(
            children: [
              SvgPicture.asset("icon"),
              15.horizontalGap,
              Expanded(
                child: Text("Doc $num", style: TextStyles.font12Regular.copyWith(color: AppColors.black)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
