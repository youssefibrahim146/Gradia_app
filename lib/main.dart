import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/dependency_injection/dependency_injection.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/utils/observers/states_observer.dart';
import 'package:gradia/gradia_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.init();
  await DependencyInjection.init();
  Bloc.observer = StatesObserver();
  await EasyLocalization.ensureInitialized();
  runApp(EasyLocalization(supportedLocales: [Locale("en"), Locale("ar")], path: "assets/translations", fallbackLocale: Locale("en"), child: GradiaApp()));
}
