import 'package:bolver/config/app_images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomImageWidget extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final String? placeholder;
  final bool? isBanner;

  const CustomImageWidget({
    super.key,
    required this.image,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.placeholder = AppImages.logo,
    this.isBanner = false,
  });

  @override
  Widget build(BuildContext context) {
    // Precache network image if valid URL
    if (image.isNotEmpty && image.contains("http")) {
      precacheImage(NetworkImage(image), context);
    } else {
      // Precache asset image
      precacheImage(AssetImage(AppImages.d1), context);
    }

    return image.isNotEmpty && image.contains("http")
        ? CachedNetworkImage(
            imageUrl: image,
            fit: fit ?? BoxFit.contain,
            height: height,
            width: width,
            placeholder: (context, url) =>
                isBanner! ? const SizedBox() : _buildPlaceholder(),
            errorWidget: (context, url, error) => _buildPlaceholder(),
          )
        : Image.asset(
            AppImages.d1,
            height: height,
            width: width,
            fit: BoxFit.contain,
          );
  }

  Widget _buildPlaceholder() {
    return Padding(
      padding: const EdgeInsets.only(left: 50, right: 50),
      child: Image.asset(
        placeholder ?? AppImages.logo,
        height: height,
        width: width,
        fit: BoxFit.contain,
      ),
    );
  }
}
