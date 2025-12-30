import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_gender_cubit/sign_up_gender_cubit.dart';

class SignUpGenderWidget extends StatelessWidget {
  final String title;
  final bool isSelected;

  const SignUpGenderWidget(this.title, {required this.isSelected, super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpGenderCubit genderCubit = context.read<SignUpGenderCubit>();
    return InkWell(
      onTap: () {
        cubit.gender = title.toLowerCase();
        genderCubit.changeGender(title.toLowerCase());
      },
      child: Row(
        children: [
          AnimatedContainer(
            width: 20,
            height: 20,
            duration: 300.milSec,
            padding: 4.allEdgeInsets,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? context.mainOrange : context.border),
            ),
            child: AnimatedContainer(
              width: 12,
              height: 12,
              duration: 300.milSec,
              decoration: BoxDecoration(shape: BoxShape.circle, color: isSelected ? context.mainOrange : context.border),
            ),
          ),
          8.horizontalGap,
          Text(title.toLowerCase().tr(), style: TextStyles.font12Regular.copyWith(color: isSelected ? context.mainOrange : context.border)),
        ],
      ),
    );
  }
}
