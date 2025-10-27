import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route.dart';
import 'package:gradia/core/Router/route_string.dart';

class GradiaApp extends StatelessWidget {
  const GradiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: StringRoute.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
