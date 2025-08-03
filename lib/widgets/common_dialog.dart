import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonDialog extends StatelessWidget {
  final String titleText;
  final String descriptionText;
  final VoidCallback onTap;
  final String? buttonText;
  final String? image;
  const CommonDialog(
      {super.key,
      required this.titleText,
      required this.descriptionText,
      required this.onTap,
      this.buttonText,
      this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height / 2,
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.whiteColor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColors.lightGreenColor,
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10, right: 10, top: 10, bottom: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.close,
                            color: AppColors.blackColor,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: Image.asset(
                        image ?? AppImages.check,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      titleText,
                      style: AppTextstyle.bold.copyWith(
                        fontSize: 24,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColors.whiteColor,
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10, right: 10, top: 5, bottom: 10),
                child: Column(
                  children: [
                    const Spacer(),
                    Text(
                      descriptionText,
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 14,
                        /// TODO : 21-02-25 my add code remove
                        color: AppColors.blackColor.withOpacity(0.5),
                        // color: AppColors.blackColor.withValues(alpha: 0.5),
                        height: 1.5,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                      textAlign: TextAlign.center,
                    ).tr(),
                    const Spacer(),
                    SizedBox(
                      height: 44,
                      width: Get.width / 3,
                      child: CommonButton(
                        title: buttonText ?? "ok",
                        ontap: onTap,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
