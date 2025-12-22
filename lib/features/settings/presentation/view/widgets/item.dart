import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/theming/styles.dart';

class Item extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;

  const Item({super.key, required this.icon, required this.title, this.onTap});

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
            Text(
              title,
              style: TextStyles.font12regular.copyWith(
                color: theme.colorScheme.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
