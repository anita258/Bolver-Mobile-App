import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:get/get.dart';

class CommonOr extends StatelessWidget {
  const CommonOr({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 30, left: 20, right: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              /// TODO : 21-02-25 my add code remove
              color: AppColors.blackColor.withOpacity(0.25),
              // color: AppColors.blackColor.withValues(alpha: 0.25),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Text(
              "OR",
              style: AppTextstyle.regular.copyWith(
                /// TODO : 21-02-25 my add code remove
                color: AppColors.blackColor.withOpacity(0.25),
                // color: AppColors.blackColor.withValues(alpha: 0.25),
                fontSize: 14,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              /// TODO : 21-02-25 my add code remove
              color: AppColors.blackColor.withOpacity(0.25),
              // color: AppColors.blackColor.withValues(alpha: 0.25),
            ),
          ),
        ],
      ),
    );
  }
}
