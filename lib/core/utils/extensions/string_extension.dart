import 'package:fluttertoast/fluttertoast.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

extension StringExtension on String {
  /// Show Toast
  Future<bool?> get showToast => Fluttertoast.showToast(msg: this, fontSize: 16, textColor: AppColors.white, backgroundColor: AppColors.primary);

  /// Generate Thumbnail
  Future<String?> get generateThumbnail => VideoThumbnail.thumbnailFile(video: this, imageFormat: ImageFormat.JPEG, quality: 75);

  /// Capitalize Names
  String get capitalizeName {
    List<String> nameSpl = trim().split(" ");
    String result = "";
    for (String name in nameSpl) {
      name.split("");
      result += "${name[0].toUpperCase()}${name.substring(1).toLowerCase()} ";
    }
    return result.trim();
  }
}
