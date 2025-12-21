import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class TabItemWidget extends StatelessWidget {
  const TabItemWidget({super.key, required this.title, required this.isActive});
  final String title;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: ColorsManager.primary),

        gradient: isActive
            ? LinearGradient(
                colors: [ColorsManager.primary, ColorsManager.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,

        color: isActive ? null : Colors.white,
      ),
      child: Text(
        title,
        style: TextStyles.font15semiBold.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.textTheme.bodySmall?.color,
        ),
      ),
    );
  }
}
