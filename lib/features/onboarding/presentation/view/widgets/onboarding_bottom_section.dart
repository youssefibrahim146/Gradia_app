import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';

import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/features/onboarding/data/model/onboarding_model.dart';

class OnboardingBottomSection extends StatelessWidget {
  final int index;
  final bool isLast;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const OnboardingBottomSection({
    super.key,
    required this.index,
    required this.isLast,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 280,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          8.margin,
          Text(
            pages[index].title,
            style: TextStyles.font20ExtraBold.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          16.margin,
          Text(
            pages[index].subTitle,
            style: TextStyles.font12regular.copyWith(
              color: ColorsManager.white,
            ),
            textAlign: TextAlign.center,
          ),
          20.margin,

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              pages.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                height: 12,
                width: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),

                  gradient: i < index
                      ? const LinearGradient(
                          colors: [
                            ColorsManager.primary,
                            ColorsManager.secondary,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: i == index
                      ? theme.colorScheme.tertiary
                      : i > index
                      ? Colors.white
                      : null,
                  border: Border.all(color: theme.colorScheme.primary),
                ),
              ),
            ),
          ),
          25.margin,

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (index > 0)
                Expanded(
                  child: ElevatedButton(
                    onPressed: onBack,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            ColorsManager.secondary,
                            ColorsManager.primary,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: theme.colorScheme.primary),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        height: 50,
                        child: Text(
                          "Back",
                          style: TextStyles.font25semiBold.copyWith(
                            color: theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (index > 0) 16.margin,

              Expanded(
                child: ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          ColorsManager.secondary,
                          ColorsManager.primary,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: theme.colorScheme.primary),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      child: Text(
                        isLast ? "Get Started" : "Next",
                        style: TextStyles.font25semiBold.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
