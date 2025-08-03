import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:get/get.dart';

PreferredSizeWidget appBar(String title) {
  return AppBar(
    elevation: 2,
    /// TODO : 21-02-25 my add code remove
    shadowColor: AppColors.blackColor.withOpacity(0.2),
    // shadowColor: AppColors.blackColor.withValues(alpha: 0.2),
    surfaceTintColor: AppColors.whiteColor,
    automaticallyImplyLeading: false,
    centerTitle: true,
    leading: GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.back();
      },
      child: const Icon(
        Icons.arrow_back,
        color: AppColors.blackColor,
        size: 24,
      ),
    ),
    backgroundColor: AppColors.whiteColor,
    title: Text(
      title,
      style: AppTextstyle.semiBold.copyWith(
        fontSize: 22,
      ),
      textDirection:
          Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
    ).tr(),
  );
}
