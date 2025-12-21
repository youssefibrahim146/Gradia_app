import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';

class FileCubit extends Cubit<File?> {
  FileCubit() : super(null);

  void setFile(File file) {
    emit(file);
  }

  void clear() {
    emit(null);
  }
}
