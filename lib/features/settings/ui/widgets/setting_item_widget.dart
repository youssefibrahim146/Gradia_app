import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class SettingItemWidget extends StatelessWidget {
  final bool withDivider;
  final String icon, title;
  final VoidCallback? onTap;
  final Widget? trailing, bottomWidget;

  const SettingItemWidget({this.onTap, this.trailing, this.bottomWidget, this.withDivider = true, required this.icon, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              SvgPicture.asset(icon, colorFilter: ColorFilter.mode(context.primarySecondary, BlendMode.srcIn)),
              16.horizontalGap,
              Expanded(
                child: Text(title, style: TextStyles.font12Regular.copyWith(color: context.primarySecondary)),
              ),
              16.horizontalGap,
              trailing ?? 0.squareGap,
            ],
          ),
        ),
        bottomWidget ?? 0.squareGap,
        if (withDivider) Divider(color: context.theme.colorScheme.secondary, height: 25, indent: 15.percentOf(context.screenWidth), endIndent: 15.percentOf(context.screenWidth)),
      ],
    );
  }
}
