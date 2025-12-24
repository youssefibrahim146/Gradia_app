import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class AboutWidget extends StatelessWidget {
  const AboutWidget({Key? key, required this.icon, required this.title, required this.description}) : super(key: key);
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyles.font12Regular.copyWith(color: ColorsManager.secondary)),
          4.verticalGap,
          Icon(icon, size: 20),
          4.verticalGap,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyles.font12Regular.copyWith(color: ColorsManager.secondary)),
                4.verticalGap,
                Text(description, style: TextStyles.font12Regular.copyWith(color: ColorsManager.secondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
