import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AuthBottomHint extends StatelessWidget {
  final String hint, link;
  final VoidCallback onLinkTap;

  const AuthBottomHint({required this.hint, required this.link, required this.onLinkTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(hint, style: AppTextStyles.font12Regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
            InkWell(
              onTap: onLinkTap,
              child: Text(
                link,
                style: AppTextStyles.font12Bold.copyWith(
                  decorationThickness: 1.5,
                  decoration: TextDecoration.underline,
                  color: context.theme.textTheme.bodySmall?.color,
                  decorationColor: context.theme.textTheme.bodySmall?.color,
                ),
              ),
            ),
          ],
        ),
        MediaQuery.of(context).viewInsets.bottom.verticalGap,
        16.verticalGap,
      ],
    );
  }
}
