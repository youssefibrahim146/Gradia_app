import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/package_selection/presentation/view/widgets/price_box_widget.dart';

class SelectAllWidget extends StatelessWidget {
  const SelectAllWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PriceBoxWidget(title: '100', text: AppStrings.perSection),
        10.horizontalGap,
        Text(AppStrings.oR, style: TextStyles.font10Bold.copyWith(color: ColorsManager.primary)),
        10.horizontalGap,
        PriceBoxWidget(text: AppStrings.fullCourse, title: '500'),
      ],
    );
  }
}
