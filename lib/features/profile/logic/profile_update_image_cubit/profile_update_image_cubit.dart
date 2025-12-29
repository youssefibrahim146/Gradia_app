import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:image_picker/image_picker.dart';

class ProfileUpdateImageCubit extends Cubit<File?> {
  ProfileUpdateImageCubit() : super(null);

  Future<void> pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null && (image.path.toLowerCase().endsWith('.png') || image.path.toLowerCase().endsWith('.jpg') || image.path.toLowerCase().endsWith('.jpeg'))) {
      emit(File(image.path));
    } else {
      "Something Went Wrong".showToast;
    }
  }
}
