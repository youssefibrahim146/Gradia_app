import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/widgets/localized_text.dart';
import 'package:gradia/core/widgets/progress_stepper.dart';

import 'package:gradia/features/sign_up/data/models/sign_up_request_model.dart';

import 'package:gradia/features/sign_up/presentation/view/widgets/loading_overlay.dart';
import 'package:gradia/features/sign_up/presentation/view/widgets/sign_up_form.dart';

import 'package:gradia/features/sign_up/presentation/view_model/sign_up_cubit.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_state.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController firstnameenController = TextEditingController();
  final TextEditingController firstnamearController = TextEditingController();
  final TextEditingController lastenController = TextEditingController();
  final TextEditingController lastarController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    phoneController.dispose();
    firstnameenController.dispose();
    firstnamearController.dispose();
    lastenController.dispose();
    lastarController.dispose();
    super.dispose();
  }

  void _submitForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final request = SignUpRequestModel(
      firstname: LocalizedText(
        en: firstnameenController.text,
        ar: firstnamearController.text,
      ),
      lastname: LocalizedText(
        en: lastenController.text,
        ar: lastarController.text,
      ),
      email: emailController.text,
      password: passwordController.text,
      phone: phoneController.text,
      gender: 'male',
    );

    context.read<SignUpCubit>().saveStep1Data(request);

    context.pushNamed(StringRoute.signUpProfile, arguments: request);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(
            success: (_) => true,
            error: (_) => true,
            orElse: () => false,
          ),
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (_) {
            context.read<StepCubit>().nextStep();
            context.pushNamed(StringRoute.signUpProfile);
          },
          error: (message) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          },
        );
      },
      child: Stack(
        children: [
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: SignUpForm(
                  formKey: _formKey,
                  firstnameenController: firstnameenController,
                  firstnamearController: firstnamearController,
                  lastenController: lastenController,
                  lastarController: lastarController,
                  emailController: emailController,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  confirmController: confirmController,
                  onSubmit: () => _submitForm(context),
                ),
              ),
            ),
          ),
          const LoadingOverlay(),
        ],
      ),
    );
  }
}
