import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/theming/styles.dart';

class ItemWithArrow extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const ItemWithArrow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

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
            16.margin,

            Expanded(
              child: Text(
                title,
                style: TextStyles.font12regular.copyWith(
                  color: theme.colorScheme.secondary,
                ),
              ),
            ),

            Text(
              value,
              style: TextStyles.font12regular.copyWith(
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            10.margin,

            SvgPicture.asset(AssetManager.arrowbottom),
          ],
        ),
      ),
    );
  }
}
