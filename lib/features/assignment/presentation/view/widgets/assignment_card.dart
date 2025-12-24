import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class AssignmentCard extends StatelessWidget {
  final String courseCode;
  final String courseTitle;
  final List<FileItem> files;
  final List<String> tags;

  const AssignmentCard({super.key, required this.courseCode, required this.courseTitle, required this.files, required this.tags});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorsManager.secondary,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 69,
                  height: 66,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  ),
                ),
                12.horizontalGap,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(courseCode, style: TextStyles.font20Medium.copyWith(color: ColorsManager.lightGray7)),

                      Text(courseTitle, style: TextStyles.font20Medium.copyWith(color: ColorsManager.lightGray7)),
                    ],
                  ),
                ),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0), child: SvgPicture.asset(AppAssets.arrow)),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ColorsManager.primary),
                    ),
                    child: Column(
                      children: [
                        for (var f in files) ...[FilePill(title: f.name, type: f.type), 8.verticalGap],
                      ],
                    ),
                  ),
                ),
                8.horizontalGap,
                Container(
                  width: 120,
                  height: 230,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ColorsManager.primary),
                  ),
                  child: Column(
                    children: tags
                        .map(
                          (t) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: ColorsManager.lightGray8, borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                children: [
                                  SvgPicture.asset(AppAssets.link),
                                  6.horizontalGap,
                                  Flexible(
                                    child: Text(t, style: TextStyles.font10Regular.copyWith(color: ColorsManager.black)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
            child: Column(
              children: [
                Center(
                  child: Text(AppStrings.viewMore, style: TextStyles.font12Regular.copyWith(color: ColorsManager.primary)),
                ),
                16.verticalGap,
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 235,
                    height: 1,
                    decoration: BoxDecoration(color: ColorsManager.primary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum FileType { pdf, doc, other }

class FileItem {
  final String name;
  final FileType type;

  const FileItem(this.name, this.type);
}

class FilePill extends StatelessWidget {
  final String title;
  final FileType type;

  const FilePill({super.key, required this.title, required this.type});

  String _iconForType(FileType t) {
    switch (t) {
      case FileType.pdf:
        return AppAssets.pdf;
      case FileType.doc:
        return AppAssets.pdf;
      default:
        return AppAssets.pdf;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,

      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(color: ColorsManager.lightGray8, borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Image.asset(_iconForType(type)),
          12.horizontalGap,
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.font12Regular.copyWith(color: ColorsManager.black),
            ),
          ),
        ],
      ),
    );
  }
}
