import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonMenu extends StatelessWidget {
  final String icon;
  final String title;
  final Color color;
  final VoidCallback onTap;
  const CommonMenu(
      {super.key,
      required this.icon,
      required this.title,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CommonIcon(
            icon: icon,
            onTap: () {},
            iconColor: color,
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: AppTextstyle.regular.copyWith(
              fontSize: 12,
              color: color,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ).tr(),
        ],
      ),
    );
  }
}
