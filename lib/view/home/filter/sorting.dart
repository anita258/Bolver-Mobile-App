import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showSortingFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "sorting",
        onApply: () {
          if (controller.selectedSorting.value.isNotEmpty) {
            Get.back();
          }
        },
        child: Obx(() => Column(
              children: [
                sortingOption(controller, "recommended"),
                sortingOption(controller, "best_sellers"),
                sortingOption(controller, "low_to_high"),
                sortingOption(controller, "high_to_low"),
                const SizedBox(height: 10),
                if (controller.selectedSorting.value.isNotEmpty)
                  Chip(
                    label: Text(
                      controller.selectedSorting.value,
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    deleteIcon: const Icon(Icons.close),
                    onDeleted: () {
                      controller.clearSorting();
                      Get.back();
                    },
                  ),
              ],
            )),
      );
    },
  );
}

Widget sortingOption(FilterController controller, String text) {
  return Obx(() => RadioListTile<String>(
        title: Text(
          text,
          style: AppTextstyle.regular.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ).tr(),
        value: text,
        groupValue: controller.selectedSorting.value,
        activeColor: Colors.black,
        onChanged: (value) {
          controller.updateSorting(value!);
        },
      ));
}
