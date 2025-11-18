import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';
import 'package:gradia/features/login/presentation/view/widgets/forget_password_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/header_login_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/left_login_widget.dart';

import 'package:gradia/features/login/presentation/view/widgets/login_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Column(
                children: [
                  const HeaderLoginWidget(),
                  CustomTextField(
                    hintText: 'example@gmail.com',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.email,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: emailController,
                  ),
                  16.margin,
                  CustomTextField(
                    hintText: '********',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.password,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: passwordController,
                    isPassword: true,
                  ),

                  const ForgetPasswordWidget(),

                  CustomButton(text: AppStrings.login, formKey: _formKey),
                  16.margin,
                  const LoginWidget(),
                  const LeftLoginWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
