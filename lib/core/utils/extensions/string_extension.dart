import 'package:fluttertoast/fluttertoast.dart';
import 'package:gradia/core/theming/colors.dart';

extension StringExtension on String {
  /// Show Toast
  Future<bool?> get showToast => Fluttertoast.showToast(
    msg: this,
    fontSize: 16,
    textColor: ColorsManager.white,
    backgroundColor: ColorsManager.primary,
  );
}
