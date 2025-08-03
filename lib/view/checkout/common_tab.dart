import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonTab extends StatelessWidget {
  final bool isTrue;
  final String title;
  final String number;
  final VoidCallback onTap;
  const CommonTab(
      {super.key,
      required this.isTrue,
      required this.title,
      required this.number,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 8,
            backgroundColor:
                isTrue ? AppColors.greenColor : AppColors.blackColor,
            child: isTrue
                ? const Icon(
                    Icons.check,
                    color: AppColors.whiteColor,
                    size: 12,
                  )
                : Text(
                    tr(number),
                    style: AppTextstyle.regular.copyWith(
                      fontSize: 10,
                      color: AppColors.whiteColor,
                    ),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
          ),
          const SizedBox(width: 5),
          Text(
            tr(title),
            style: AppTextstyle.regular.copyWith(
              fontSize: 16,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          )
        ],
      ),
    );
  }
}
