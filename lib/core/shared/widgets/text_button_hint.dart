import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class TextButtonHint extends StatelessWidget {
  final bool withTag;
  final String? upText;
  final Color? linkColor;
  final String hint, link;
  final VoidCallback onLinkTap;

  const TextButtonHint({this.withTag = true, this.upText, required this.hint, required this.link, required this.onLinkTap, this.linkColor, super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: withTag ? "textButton" : "",
      child: Card(
        color: context.transparent,
        elevation: 0,
        child: Column(
          children: [
            if (upText != null) Text(upText!, style: TextStyles.font12Medium.copyWith(color: linkColor ?? context.whiteSecondary)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(hint, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                InkWell(
                  onTap: onLinkTap,
                  child: Text(
                    link,
                    style: TextStyles.font12Bold.copyWith(
                      decorationThickness: 1.5,
                      decoration: TextDecoration.underline,
                      color: linkColor ?? context.whiteSecondary,
                      decorationColor: linkColor ?? context.whiteSecondary,
                    ),
                  ),
                ),
              ],
            ),
            MediaQuery.of(context).viewInsets.bottom.verticalGap,
          ],
        ),
      ),
    );
  }
}
