import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/features/package_selection/presentation/view/widgets/price_box_widget.dart';

class SelectAllWidget extends StatelessWidget {
  const SelectAllWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PriceBoxWidget(title: '100', text: AppStrings.perSection),
        10.margin,
        Text(
          AppStrings.oR,
          style: TextStyles.font10Bold.copyWith(color: ColorsManager.primary),
        ),
        10.margin,
        PriceBoxWidget(text: AppStrings.fullCourse, title: '500'),
      ],
    );
  }
}
