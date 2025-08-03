// ignore_for_file: unrelated_type_equality_checks

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:get/get.dart';

class NotificationView extends StatelessWidget {
  final String title;
  final bool value;
  final Function(bool)? ontap;

  const NotificationView(
      {super.key, required this.title, required this.value, this.ontap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextstyle.regular.copyWith(
                  fontSize: 16,
                  color: value == false
                  /// TODO : 21-02-25 my add code remove
                      ? AppColors.blackColor.withOpacity(0.5)
                      // ? AppColors.blackColor.withValues(alpha: 0.5)
                      : AppColors.blackColor,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ).tr(),
              SizedBox(
                height: 20,
                child: CupertinoSwitch(
                  value: value,
                  onChanged: ontap,
                  /// TODO : 21-02-25 my add code remove
                  // activeTrackColor: AppColors.pinkColor, // Fixed here
                  // inactiveTrackColor: AppColors.blackColor.withOpacity(0.2), // Fixed here
                  activeColor: AppColors.pinkColor,
                  trackColor: AppColors.blackColor.withOpacity(0.2),
                  // inactiveTrackColor: AppColors.blackColor.withValues(alpha: 0.2),

                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 15),
          child: Divider(
            /// TODO : 21-02-25 my add code remove
            color: AppColors.blackColor.withOpacity(0.1),
            // color: AppColors.blackColor.withValues(alpha: 0.1),
          ),
        ),
      ],
    );
  }
}
