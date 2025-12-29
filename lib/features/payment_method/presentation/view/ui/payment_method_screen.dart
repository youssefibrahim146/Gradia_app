import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/bottom_payment.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/payment_method/presentation/view/widgets/big_knet_button_widget.dart';
import 'package:gradia/features/payment_method/presentation/view/widgets/outlined_apple_pay_widget.dart';
import 'package:gradia/features/payment_method/presentation/view/widgets/payment_card_row_widget.dart';
import 'package:gradia/features/payment_method/presentation/view/widgets/payment_center_widget.dart';
import 'package:gradia/features/payment_method/presentation/view/widgets/payment_method_widget.dart';

class PaymentMethodScreen extends StatelessWidget {
  const PaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderGradiaApp(),
              18.verticalGap,

              Center(
                child: Text(
                  AppStrings.myPaymentCards,
                  style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: AppColors.secondary),
                ),
              ),

              16.verticalGap,

              PaymentCardRowWidget(context: context, leading: Image.asset(AppAssets.knetpayment, width: 68, height: 45), title: 'Saif A... M.....', subtitle: 'For Payment'),

              PaymentCardRowWidget(context: context, leading: Image.asset(AppAssets.applepay, width: 68, height: 45), title: 'Saif A... M.....', subtitle: 'For Payment'),

              8.verticalGap,
              PaymentMethodWidget(),

              40.verticalGap,

              PaymentCenterWidget(),

              18.verticalGap,

              BigKnetButtonWidget(),
              8.verticalGap,
              OutlinedApplePayWidget(),

              18.verticalGap,

              BottomPayment(),
            ],
          ),
        ),
      ),
    );
  }
}
