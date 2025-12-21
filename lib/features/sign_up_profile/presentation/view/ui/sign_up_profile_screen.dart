import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/widgets/custom_button.dart';

import 'package:gradia/core/widgets/progress_stepper.dart';
import 'package:gradia/features/sign_up/data/model/sign_up_request_model.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_cubit.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_state.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/build_custom_text_field.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/header_sign_up_profile.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/left_sign_up_profile_widget.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/sign_up_profile_widget.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/uplode_file_widget.dart';
import 'package:gradia/features/sign_up_profile/presentation/view_model/file_cubit.dart';

class SignUpProfileScreen extends StatefulWidget {
  const SignUpProfileScreen({super.key, required this.signupData});
  final SignUpRequestModel signupData;

  @override
  State<SignUpProfileScreen> createState() => _SignUpProfileScreenState();
}

class _SignUpProfileScreenState extends State<SignUpProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController universityController = TextEditingController();
  final TextEditingController facultyController = TextEditingController();
  final TextEditingController specialization1Controller =
      TextEditingController();
  final TextEditingController specialization2Controller =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    universityController.text = widget.signupData.university ?? '';
    facultyController.text = widget.signupData.faculty ?? '';
    if ((widget.signupData.specializations?.isNotEmpty ?? false)) {
      specialization1Controller.text = widget.signupData.specializations![0];
      if (widget.signupData.specializations!.length > 1) {
        specialization2Controller.text = widget.signupData.specializations![1];
      }
    }
  }

  @override
  void dispose() {
    universityController.dispose();
    facultyController.dispose();
    specialization1Controller.dispose();
    specialization2Controller.dispose();
    super.dispose();
  }

  void _submitStep2(File? civilIdFile) {
    if (!_formKey.currentState!.validate()) return;

    final fullRequest = SignUpRequestModel(
      firstname: widget.signupData.firstname,
      lastname: widget.signupData.lastname,
      email: widget.signupData.email,
      password: widget.signupData.password,
      phone: widget.signupData.phone,
      gender: widget.signupData.gender,
      university: universityController.text,
      faculty: facultyController.text,
      specializations: [
        specialization1Controller.text,
        specialization2Controller.text,
      ],
      civilIdPic: civilIdFile,
    );

    context.read<SignUpCubit>().signUp(fullRequest);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => FileCubit(),
      child: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (_) {
              context.pushNamed(StringRoute.home);
            },
            error: (message) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));
            },
          );
        },
        child: Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const HeaderSignUpProfile(),
                      16.margin,
                      SizedBox(
                        height: 60,
                        child: BlocBuilder<StepCubit, int>(
                          builder: (context, step) {
                            return CustomStepperHeader(currentStep: step + 1);
                          },
                        ),
                      ),
                      16.margin,
                      BuildCustomTextField(
                        controller: universityController,
                        label: AppStrings.university,
                        options: const [
                          "Egypt",
                          "UAE",
                          "Saudi Arabia",
                          "Qatar",
                        ],
                        requiredField: true,
                      ),
                      16.margin,
                      BuildCustomTextField(
                        controller: facultyController,
                        label: AppStrings.faculty,
                        options: const [
                          "Computer Science",
                          "Engineering",
                          "Business",
                        ],
                        requiredField: true,
                      ),
                      16.margin,
                      BuildCustomTextField(
                        controller: specialization1Controller,
                        label: AppStrings.specialization1,
                        options: const ["AI", "ML", "Data Science"],
                        requiredField: true,
                      ),
                      16.margin,
                      BuildCustomTextField(
                        controller: specialization2Controller,
                        label: AppStrings.specialization2,
                        options: const ["AI", "ML", "Data Science"],
                        requiredField: false,
                      ),
                      16.margin,
                      BlocBuilder<FileCubit, File?>(
                        builder: (context, civilIdFile) {
                          return UplodeFileWidget(
                            selectedFile: civilIdFile,
                            onFileSelected: (file) {
                              context.read<FileCubit>().setFile(file);
                            },
                          );
                        },
                      ),
                      16.margin,
                      BlocBuilder<FileCubit, File?>(
                        builder: (context, civilIdFile) {
                          return CustomButton(
                            onValid: () => _submitStep2(civilIdFile),
                            text: AppStrings.submitAndLogin,
                            formKey: _formKey,
                            width: 340,
                          );
                        },
                      ),
                      10.margin,
                      const SignUpProfileWidget(),
                      const LeftSignUpProfileWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
