import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class UplodeFileWidget extends StatelessWidget {
  final File? selectedFile;
  final ValueChanged<File> onFileSelected;

  const UplodeFileWidget({
    super.key,
    required this.selectedFile,
    required this.onFileSelected,
  });

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );

    if (result != null && result.files.single.path != null) {
      onFileSelected(File(result.files.single.path!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.civilIdOrPassport,
                style: TextStyles.font12regular.copyWith(
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
              Text(
                AppStrings.itsOk,
                style: TextStyles.font8Light.copyWith(
                  color: ColorsManager.primary,
                ),
              ),
            ],
          ),
        ),

        2.margin,

        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: _pickFile,
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorsManager.lightGray3),
            ),
            child: Center(
              child: selectedFile == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AssetManager.uploadFile,
                          height: 24,
                          width: 24,
                        ),
                        Text(
                          AppStrings
                              .pleaseMakeSureToUploadItWithFollowingFormats,
                          style: TextStyles.font5Medium.copyWith(
                            color: ColorsManager.black,
                          ),
                        ),
                        Text(
                          AppStrings.fileFormats,
                          style: TextStyles.font5Light.copyWith(
                            color: ColorsManager.black,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      selectedFile!.path.split('/').last,
                      style: TextStyles.font12Medium,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
