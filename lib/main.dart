import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/theming/cubit/theme_cubit.dart';

import 'package:gradia/gradia_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    BlocProvider(create: (context) => ThemeCubit(), child: const GradiaApp()),
  );
}
