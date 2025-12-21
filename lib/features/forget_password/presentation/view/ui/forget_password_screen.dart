import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';
import 'package:gradia/features/forget_password/presentation/view/widgets/forget_password_widget.dart';
import 'package:gradia/features/forget_password/presentation/view/widgets/header_widget_forget_password.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();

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
                  HeaderWidgetForgetPassword(),
                  CustomTextField(
                    width: 340,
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
                  CustomButton(
                    text: AppStrings.nextbottom,
                    formKey: _formKey,
                    width: 340,
                    onValid: () {
                      context.pushNamed(StringRoute.verfication);
                    },
                  ),
                  16.margin,
                  ForgetPasswordWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
