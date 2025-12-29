import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/helpers/image_cash_helper.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';

class CachedNetworkImageWidget extends StatelessWidget {
  final BoxFit fit;
  final double size;
  final String imageUrl;
  final double? height, width;

  const CachedNetworkImageWidget(this.imageUrl, {this.height, this.width, this.fit = BoxFit.cover, this.size = 24, super.key});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      fit: fit,
      imageUrl: imageUrl,
      width: width ?? size,
      height: height ?? size,
      cacheManager: ImageCacheManager.instance,
      placeholder: (context, url) {
        return SizedBox(
          width: 50.percentOf(size),
          height: 50.percentOf(size),
          child: SizedBox(width: size, height: size, child: context.isDark ? (50.percentOf(size)).darkLoading : (50.percentOf(size)).lightLoading),
        );
      },
      errorWidget: (context, url, error) {
        return Icon(Icons.error_outline_rounded, color: AppColors.white, size: 50.percentOf(size));
      },
    );
  }
}
