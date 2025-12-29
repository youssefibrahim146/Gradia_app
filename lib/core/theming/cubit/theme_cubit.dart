import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeDataCubit extends Cubit<ThemeMode> {
  ThemeMode currentTheme;

  ThemeDataCubit(this.currentTheme) : super(currentTheme);

  void toggleTheme() {
    if (state == ThemeMode.system) {
      final brightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
      emit(brightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark);
    } else {
      emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
    }
  }

  void setTheme(ThemeMode mode) {
    emit(mode);
  }
}
