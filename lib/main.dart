import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/get_it/injection_sl.dart';
import 'package:gradia/core/helpers/cache_helper.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';

import 'package:gradia/gradia_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();

  await CacheHelper().init();
  await init();

  runApp(
    BlocProvider(create: (context) => ThemeCubit(), child: const GradiaApp()),
  );
}
