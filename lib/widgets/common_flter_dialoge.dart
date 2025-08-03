import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonFilterDialog extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onApply;

  const CommonFilterDialog({
    super.key,
    required this.title,
    required this.child,
    this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppColors.whiteColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTextstyle.semiBold.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            child,
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: CommonButton(
                title: "apply",
                ontap: onApply ?? () {},
                bgColor: AppColors.blackColor,
                textColor: AppColors.whiteColor,
                textSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
