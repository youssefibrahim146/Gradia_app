import 'package:flutter/material.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/features/onboarding/data/model/onboarding_model.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingModel page;
  final int index;

  const OnboardingContent({super.key, required this.page, required this.index});

  @override
  Widget build(BuildContext context) {
    Alignment imageAlignment;
    if (index == 0) {
      imageAlignment = Alignment.centerRight;
    } else if (index == 1) {
      imageAlignment = Alignment.center;
    } else {
      imageAlignment = Alignment.centerLeft;
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Align(
            alignment: imageAlignment,
            child: Image.asset(page.image, height: 250),
          ),
        ),

        Align(alignment: imageAlignment, child: Image.asset(page.line)),

        12.margin,
      ],
    );
  }
}
