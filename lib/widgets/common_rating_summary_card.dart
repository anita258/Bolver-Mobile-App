import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'dart:ui' as ui;

class RatingSummaryCard extends StatelessWidget {
  final double averageRating;

  const RatingSummaryCard({
    Key? key,
    required this.averageRating,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int percentage = ((averageRating / 5) * 100).round();

    return Container(
      height: 118,
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.whiteColor.withOpacity(0.12),
          ),
        ],
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            AppColors.mediumPinkColor.withOpacity(0.3),
            AppColors.mediumWhiteColor.withOpacity(0.3),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.checkBlack,
                height: 34,
                width: 34,
              ),
              const SizedBox(width: 10),
              Text(
                "$percentage%",
                style: AppTextstyle.regular.copyWith(fontSize: 22),
                textDirection: Get.locale?.languageCode == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
            ],
          ),
          Text(
            "OF RESPONDENTS WOULD RECOMMEND THIS TO A FRIEND",
            style: AppTextstyle.extraLight.copyWith(fontSize: 14),
            textAlign: TextAlign.center,
            textDirection: Get.locale?.languageCode == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}
