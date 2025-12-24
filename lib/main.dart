import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/get_it/injection_sl.dart';
import 'package:gradia/core/helpers/cache_helper.dart';
import 'package:gradia/core/helpers/hive_helper.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';
import 'package:gradia/core/utils/constants/app_bloc_observer.dart';
import 'package:gradia/gradia_app.dart';

void main() {
  runApp(BlocProvider(create: (context) => ThemeCubit(), child: const GradiaApp()));

  Future.microtask(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await init();
    await HiveHelper.init();
    await CacheHelper().init();
    Bloc.observer = AppBlocObserver();
  });
}
