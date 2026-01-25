import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/data/models/sign_up_university_faculty_specialization_response_body_model.dart';

class SignUpSpecializationsBottomSheetWidget extends StatefulWidget {
  final List<SignUpUniversityFacultySpecializationResponseBodyModel>? specializations;

  const SignUpSpecializationsBottomSheetWidget(this.specializations, {super.key});

  @override
  State<SignUpSpecializationsBottomSheetWidget> createState() => _SignUpSpecializationsBottomSheetWidgetState();
}

class _SignUpSpecializationsBottomSheetWidgetState extends State<SignUpSpecializationsBottomSheetWidget> {
  List<SignUpUniversityFacultySpecializationResponseBodyModel> backSpecializations = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: 16.allEdgeInsets,
      decoration: BoxDecoration(color: context.background, borderRadius: 25.topRadius),
      child: Column(
        children: [
          Container(
            height: 4,
            width: 10.percentOf(context.screenWidth),
            decoration: BoxDecoration(color: context.border.withAlpha(75), borderRadius: 999.allBorderRadius),
          ),
          20.verticalGap,
          Text("selectSpecialization".tr(), style: TextStyles.font18Bold.copyWith(color: context.whiteSecondary)),
          20.verticalGap,
          ListView.separated(
            shrinkWrap: true,
            padding: 0.allEdgeInsets,
            physics: NeverScrollableScrollPhysics(),
            itemCount: widget.specializations?.length ?? 0,
            itemBuilder: (_, int index) {
              SignUpUniversityFacultySpecializationResponseBodyModel? specialization = widget.specializations?[index];
              return InkWell(
                onTap: () {
                  if (specialization != null) {
                    if (backSpecializations.contains(specialization)) {
                      setState(() {
                        backSpecializations.remove(specialization);
                      });
                    } else {
                      setState(() {
                        backSpecializations.add(specialization);
                      });
                    }
                  }
                },
                child: Container(
                  padding: 16.allEdgeInsets,
                  decoration: BoxDecoration(
                    color: backSpecializations.contains(specialization) ? context.border.withAlpha(100) : context.transparent,
                    borderRadius: 12.allBorderRadius,
                    border: Border.all(color: context.border),
                  ),
                  child: Text(context.isArabic ? specialization?.name.ar ?? "" : specialization?.name.en ?? "", style: TextStyles.font16Regular.copyWith(color: context.whiteSecondary)),
                ),
              );
            },
            separatorBuilder: (_, _) {
              return 12.verticalGap;
            },
          ),
          25.verticalGap,
          CustomButton(
            width: double.infinity,
            onClick: () => context.back(result: backSpecializations),
            title: "save".tr().toUpperCase(),
          ),
        ],
      ),
    );
  }
}
