import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';

class ItemWithArrow extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const ItemWithArrow({super.key, required this.icon, required this.title, required this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            SvgPicture.asset(icon, color: theme.iconTheme.color),
            16.horizontalGap,

            Expanded(
              child: Text(title, style: TextStyles.font12Regular.copyWith(color: theme.colorScheme.secondary)),
            ),

            Text(value, style: TextStyles.font12Regular.copyWith(color: theme.textTheme.bodyLarge?.color)),
            10.horizontalGap,

            SvgPicture.asset(AppAssets.arrowbottom),
          ],
        ),
      ),
    );
  }
}
