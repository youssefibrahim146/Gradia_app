import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AuthBottomHint extends StatelessWidget {
  final bool withTag;
  final String hint, link;
  final VoidCallback onLinkTap;

  const AuthBottomHint({this.withTag = true, required this.hint, required this.link, required this.onLinkTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: withTag ? "textButton" : "",
      child: Card(
        color: context.transparent,
        elevation: 0,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(hint, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                InkWell(
                  onTap: onLinkTap,
                  child: Text(
                    link,
                    style: TextStyles.font12Bold.copyWith(decorationThickness: 1.5, decoration: TextDecoration.underline, color: context.whiteSecondary, decorationColor: context.whiteSecondary),
                  ),
                ),
              ],
            ),
            MediaQuery.of(context).viewInsets.bottom.verticalGap,
            16.verticalGap,
          ],
        ),
      ),
    );
  }
}
