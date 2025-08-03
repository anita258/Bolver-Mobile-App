import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:flutter/material.dart';

class CommonIcon extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final double? height;
  final double? width;

  const CommonIcon(
      {super.key,
      required this.icon,
      required this.onTap,
      this.iconColor,
      this.height,
      this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: SizedBox(
        height: height ?? 24,
        width: width ?? 24,
        child: Image.asset(
          icon,
          color: iconColor ?? AppColors.lightBlackColor,
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}

class CommonCurrency extends StatelessWidget {
  final Color? iconColor;
  final double? height;
  final double? width;

  const CommonCurrency({super.key, this.iconColor, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 24,
      width: width ?? 24,
      child: Image.asset(
        AppImages.currency,
        color: iconColor ?? AppColors.lightBlackColor,
        fit: BoxFit.fill,
      ),
    );
  }
}
