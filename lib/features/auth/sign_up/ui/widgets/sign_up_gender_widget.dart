import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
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
              border: Border.all(color: isSelected ? ColorsManager.primary : ColorsManager.grey),
            ),
            child: AnimatedContainer(
              width: 12,
              height: 12,
              duration: 300.milSec,
              decoration: BoxDecoration(shape: BoxShape.circle, color: isSelected ? ColorsManager.primary : ColorsManager.grey),
            ),
          ),
          8.horizontalGap,
          Text(title, style: AppTextStyles.font12Regular.copyWith(color: isSelected ? ColorsManager.primary : ColorsManager.grey)),
        ],
      ),
    );
  }
}
