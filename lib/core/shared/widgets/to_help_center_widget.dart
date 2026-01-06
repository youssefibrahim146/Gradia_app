import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gradia/core/shared/widgets/text_button_hint.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class ToHelpCenterWidget extends StatelessWidget {
  const ToHelpCenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButtonHint(
      withTag: false,
      onLinkTap: () {},
      hint: "toHelpCenter".tr(),
      link: "technicalSupport".tr(),
      linkColor: context.mainOrange,
      upText: "inCaseIfYouAlreadyBuyCoursesAndNotShownHere".tr(),
    );
  }
}
