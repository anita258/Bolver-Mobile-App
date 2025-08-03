import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class LogoutDialog extends StatelessWidget {
  final String titleText;
  final String descriptionText;
  final VoidCallback onTap;
  final VoidCallback? cancelOnTap;
  final String? buttonText;
  final String? image;
  const LogoutDialog(
      {super.key,
      required this.titleText,
      required this.descriptionText,
      required this.onTap,
      this.buttonText,
      this.image,
      this.cancelOnTap});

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
                /// TODO : 21-02-25 my add code remove
                color: AppColors.redColor.withOpacity(0.1),
                // color: AppColors.redColor.withValues(alpha: 0.1),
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
                      width: Get.width,
                      child: Row(
                        children: [
                          Expanded(
                            child: CommonButton(
                              title: "cancel",
                              ontap: cancelOnTap ?? () {},
                              bgColor: Colors.transparent,
                              /// TODO : 21-02-25 my add code remove
                              borderColor: AppColors.blackColor.withOpacity(0.3),
                              textColor: AppColors.blackColor.withOpacity(0.3),
                              // borderColor: AppColors.blackColor.withValues(alpha: 0.3),
                              // textColor: AppColors.blackColor.withValues(alpha: 0.3),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: CommonButton(
                              title: buttonText ?? "OK",
                              ontap: onTap,
                            ),
                          ),
                        ],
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
