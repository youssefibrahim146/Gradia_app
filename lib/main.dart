import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/dependency_injection/dependency_injection.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';
import 'package:gradia/core/utils/observers/states_observer.dart';
import 'package:gradia/gradia_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.init();
  await DependencyInjection.init();
  Bloc.observer = StatesObserver();
  runApp(BlocProvider(create: (context) => ThemeCubit(), child: const GradiaApp()));
}
