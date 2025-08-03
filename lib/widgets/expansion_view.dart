import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class ExpansionView extends StatelessWidget {
  final String title;
  final List menu;
  const ExpansionView({super.key, required this.title, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.only(left: 16, right: 16),
        childrenPadding: EdgeInsets.zero,
        title: Text(
          title,
          style: AppTextstyle.medium.copyWith(
            fontSize: 16,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ).tr(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              menu.length,
              (index) {
                debugPrint('menu====>${menu.length}');
                return Padding(
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 10, bottom: 10),
                  child: Row(
                    children: [
                      Text(
                        menu[index],
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 16,
                          color: AppColors.lightBlackColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
