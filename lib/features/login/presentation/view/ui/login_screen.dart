import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';
import 'package:gradia/features/login/data/model/login_request_model.dart';
import 'package:gradia/features/login/presentation/view/widgets/forget_password_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/header_login_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/left_login_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/login_widget.dart';
import 'package:gradia/features/login/presentation/view/widgets/rich_text_login.dart';
import 'package:gradia/features/login/presentation/view_model/login_cubit.dart';
import 'package:gradia/features/login/presentation/view_model/login_state.dart';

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
      body: BlocListener<LoginCubit, LoginState>(
        listenWhen: (_, current) => current.maybeWhen(
          success: (_) => true,
          error: (_) => true,
          orElse: () => false,
        ),

        listener: (context, state) {
          state.whenOrNull(
            success: (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Login Success ',
                    style: TextStyles.font14Medium.copyWith(
                      color: ColorsManager.white,
                    ),
                  ),
                  backgroundColor: ColorsManager.primary,
                ),
              );
              context.pushNamed(StringRoute.home);
            },
            error: (message) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));
            },
          );
        },

        child: SingleChildScrollView(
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
                      label: RichTextLogin(
                        theme: theme,
                        text: AppStrings.email,
                      ),
                      controller: emailController,
                    ),

                    16.margin,

                    CustomTextField(
                      hintText: '********',
                      label: RichTextLogin(
                        theme: theme,
                        text: AppStrings.password,
                      ),
                      controller: passwordController,
                      isPassword: true,
                    ),

                    const ForgetPasswordWidget(),

                    BlocBuilder<LoginCubit, LoginState>(
                      buildWhen: (_, current) => current.maybeWhen(
                        loading: () => true,
                        initial: () => true,
                        error: (_) => true,
                        orElse: () => false,
                      ),
                      builder: (context, state) {
                        final isLoading = state.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );

                        return CustomButton(
                          text: isLoading ? 'Loading...' : AppStrings.login,
                          formKey: _formKey,
                          onValid: isLoading
                              ? null
                              : () {
                                  context.read<LoginCubit>().login(
                                    LoginRequestModel(
                                      email: emailController.text.trim(),
                                      password: passwordController.text.trim(),
                                    ),
                                  );
                                },
                        );
                      },
                    ),

                    16.margin,
                    const LoginWidget(),
                    const LeftLoginWidget(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
