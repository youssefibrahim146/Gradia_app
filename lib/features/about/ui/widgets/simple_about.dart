import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class AboutSubSectionWidget extends StatelessWidget {
  final String text;

  const AboutSubSectionWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 0.onlyEdgeInsets(right: context.locale.languageCode == "ar" ? 20 : null, left: context.locale.languageCode == "ar" ? null : 20),
      child: Text(text, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
    );
  }
}
