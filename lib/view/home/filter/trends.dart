import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showTrendsFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "trends",
        onApply: controller.selectedTrends.isEmpty ? () {} : () => Get.back(),
        child: Obx(() => Column(
              children: [
                Column(
                  children: controller.trendOptions
                      .map((trend) => trendOption(controller, trend))
                      .toList(),
                ),
                const SizedBox(height: 10),
                if (controller.selectedTrends.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: controller.selectedTrends
                        .map((trend) => Chip(
                              label: Text(
                                trend,
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                              deleteIcon: const Icon(Icons.close, size: 18),
                              onDeleted: () {
                                controller.toggleTrend(trend);
                              },
                            ))
                        .toList(),
                  ),
              ],
            )),
      );
    },
  );
}

Widget trendOption(FilterController controller, String text) {
  return Obx(() => GestureDetector(
        onTap: () {
          controller.toggleTrend(text);
        },
        child: Row(
          children: [
            Checkbox(
              value: controller.selectedTrends.contains(text),
              activeColor: Colors.black,
              onChanged: (bool? value) {
                controller.toggleTrend(text);
              },
            ),
            Text(
              text,
              style: AppTextstyle.regular.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
          ],
        ),
      ));
}
