import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonHelpCenter extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const CommonHelpCenter({
    super.key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 56,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grayColor, width: 0.5),
        ),
        child: ListTile(
          leading: SizedBox(
            width: 24,
            height: 24,
            child: Image.asset(imagePath),
          ),
          title: Text(
            title,
            style: AppTextstyle.regular.copyWith(
              fontSize: 16,
              color: AppColors.blackColor,
            ),
            textAlign: context.locale.languageCode == 'ar'
                ? TextAlign.right
                : TextAlign.left,
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ).tr(),
          trailing: const Icon(Icons.arrow_forward_ios,
              size: 16, color: AppColors.blackColor),
          onTap: onTap,
        ),
      ),
    );
  }
}
