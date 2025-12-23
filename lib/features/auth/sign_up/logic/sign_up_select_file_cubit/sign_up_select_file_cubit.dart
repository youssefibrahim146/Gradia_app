import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpSelectFileCubit extends Cubit<File?> {
  SignUpSelectFileCubit() : super(null);

  Future<void> selectFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ["pdf", "jpg", "png", "jpeg"]);
    if (result != null && result.files.single.path != null) {
      emit(File(result.files.single.path!));
    }
  }

  Future<void> removeFile() async {
    emit(null);
  }
}
