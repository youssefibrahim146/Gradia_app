import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_payment.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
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
              18.margin,

              Center(
                child: Text(
                  AppStrings.myPaymentCards,
                  style: TextStyles.font20SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.secondary,
                  ),
                ),
              ),

              16.margin,

              PaymentCardRowWidget(
                context: context,
                leading: Image.asset(
                  AssetManager.knetpayment,
                  width: 68,
                  height: 45,
                ),
                title: 'Saif A... M.....',
                subtitle: 'For Payment',
              ),

              PaymentCardRowWidget(
                context: context,
                leading: Image.asset(
                  AssetManager.applepay,
                  width: 68,
                  height: 45,
                ),
                title: 'Saif A... M.....',
                subtitle: 'For Payment',
              ),

              8.margin,
              PaymentMethodWidget(),

              40.margin,

              PaymentCenterWidget(),

              18.margin,

              BigKnetButtonWidget(),
              8.margin,
              OutlinedApplePayWidget(),

              18.margin,

              BottomPayment(),
            ],
          ),
        ),
      ),
    );
  }
}
