import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';
import 'package:gradia/features/new_password/presentation/view/widgets/header_new_password_widget.dart';
import 'package:gradia/features/new_password/presentation/view/widgets/new_password_widget.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    confirmPasswordController.dispose();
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
                  HeaderNewPasswordWidget(),

                  CustomTextField(
                    width: 340,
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
                  16.margin,
                  CustomTextField(
                    width: 340,
                    hintText: '********',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.confirmPassword,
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

                  16.margin,
                  CustomButton(
                    onValid: () {
                      context.pushNamed(StringRoute.login);
                    },
                    text: AppStrings.login,
                    formKey: _formKey,
                    width: 340,
                  ),
                  16.margin,
                  NewPasswordWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
