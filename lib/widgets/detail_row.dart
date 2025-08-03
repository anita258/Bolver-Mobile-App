import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class DetailRow extends StatelessWidget {
  final String title;
  final VoidCallback ontap;
  const DetailRow({super.key, required this.title, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: ontap,
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 14, bottom: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextstyle.regular.copyWith(
                    fontSize: 16,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  /// TODO : 21-02-25 my add code remove
                  color: AppColors.lightBlackColor.withOpacity(0.8),
                  // color: AppColors.lightBlackColor.withValues(alpha: 0.8),
                ),
              ],
            ),
          ),
          Divider(
            /// TODO : 21-02-25 my add code remove
            color: AppColors.blackColor.withOpacity(0.1),
            // color: AppColors.blackColor.withValues(alpha: 0.1),
          ),
        ],
      ),
    );
  }
}
