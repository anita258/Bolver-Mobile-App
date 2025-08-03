import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonAccountRow extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;
  final bool isBold;

  const CommonAccountRow({
    super.key,
    required this.imagePath,
    required this.title,
    required this.onTap,
    this.iconColor = AppColors.blackColor,
    this.textColor = AppColors.blackColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Container(
        color: AppColors.whiteColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Image.asset(
                imagePath,
                width: 24,
                height: 24,
                color: iconColor,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: AppTextstyle.regular.copyWith(
                  fontSize: 16,
                  color: textColor ?? AppColors.whiteColor,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ).tr(),
              const Spacer(),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.grayColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
