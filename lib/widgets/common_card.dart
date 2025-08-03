import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonCard extends StatelessWidget {
  final String image;
  final String title;

  const CommonCard({
    super.key,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),

        /// TODO : 21-02-25 my add code remove
        color: AppColors.lightWhiteColor.withOpacity(0.5),
        // color: AppColors.lightWhiteColor.withValues(alpha: 0.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CommonIcon(
            icon: image,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: AppTextstyle.extraLight.copyWith(
              fontSize: 11,
            ),
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ).tr(),
        ],
      ),
    );
  }
}
