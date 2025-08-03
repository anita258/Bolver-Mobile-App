import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonButton extends StatelessWidget {
  final Color? bgColor;
  final Color? borderColor;
  final Color? textColor;
  final String title;
  final String? icon;
  final VoidCallback ontap;
  final bool? isRight;
  final double? textSize;
  final double? radius;

  const CommonButton(
      {super.key,
      this.bgColor,
      required this.title,
      this.textColor,
      required this.ontap,
      this.icon,
      this.borderColor,
      this.isRight = false,
      this.textSize,
      this.radius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: ontap,
      child: Container(
        height: 50,
        width: Get.width,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor ?? AppColors.blackColor,
          ),
          color: bgColor ?? AppColors.blackColor,
          borderRadius: BorderRadius.circular(radius ?? 8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isRight == false && icon != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: SizedBox(
                      height: 24,
                      width: 24,
                      child: Image.asset(icon!),
                    ),
                  )
                : const SizedBox(),
            Text(
              title,
              style: AppTextstyle.semiBold.copyWith(
                fontSize: textSize ?? 16,
                color: textColor ?? AppColors.whiteColor,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ).tr(),
            isRight == true && icon != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: SizedBox(
                      height: 24,
                      width: 24,
                      child: Image.asset(icon!),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final Color? bgColor;
  final Color? borderColor;
  final Color? textColor;
  final String title;
  final String? icon;
  final VoidCallback ontap;

  final double? textSize;
  const SocialButton(
      {super.key,
      this.bgColor,
      required this.title,
      this.textColor,
      required this.ontap,
      this.icon,
      this.borderColor,
      this.textSize});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: ontap,
      child: Container(
        height: 50,
        width: Get.width,
        decoration: BoxDecoration(
          border: Border.all(
            color: borderColor ?? AppColors.blackColor,
          ),
          color: bgColor ?? AppColors.blackColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: Get.locale == 'ar' ? 14 : 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon != null
                  ? Expanded(
                      child: Row(
                        mainAxisAlignment: Get.locale == 'ar'
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: SizedBox(
                              height: 24,
                              width: 24,
                              child: Image.asset(icon!),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),
              Expanded(
                flex: 2,
                child: Text(
                  title,
                  style: AppTextstyle.semiBold.copyWith(
                    fontSize: textSize ?? 16,
                    color: textColor ?? AppColors.whiteColor,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
