import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonRow extends StatelessWidget {
  final Color? bgColor;
  final Color? textColor;
  final String title;
  final String image;
  final bool isHome;
  final VoidCallback onTap;
  const CommonRow(
      {super.key,
      this.bgColor,
      this.textColor,
      required this.title,
      required this.image,
      this.isHome = false,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Container(
        height: 64,
        width: Get.width,
        decoration: BoxDecoration(
          color: bgColor ?? AppColors.whiteColor,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Row(
            children: [
              CommonIcon(
                icon: image,
                onTap: () {},
                iconColor: textColor ?? AppColors.lightBlackColor,
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: AppTextstyle.regular.copyWith(
                  fontSize: 16,
                  color: textColor ?? AppColors.lightBlackColor,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ).tr(),
              const Spacer(),
              Icon(
                isHome ? Icons.close : Icons.arrow_forward_ios,
                color: textColor ?? AppColors.lightBlackColor,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
