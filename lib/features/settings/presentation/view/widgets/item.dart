import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/theming/text_styles.dart';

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
            16.horizontalGap,
            Text(title, style: TextStyles.font12Regular.copyWith(color: theme.colorScheme.secondary)),
          ],
        ),
      ),
    );
  }
}
