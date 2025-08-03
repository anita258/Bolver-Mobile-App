import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showDiscountFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "discount_size",
        onApply: () {
          if (controller.selectedDiscounts.isNotEmpty) {
            Get.back();
          }
        },
        child: Obx(() => Column(
              children: [
                discountOption(controller, "40%"),
                discountOption(controller, "30%"),
                discountOption(controller, "20%"),
                discountOption(controller, "15%"),
                const SizedBox(height: 10),
                if (controller.selectedDiscounts.isNotEmpty)
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: controller.selectedDiscounts
                        .map(
                          (discount) => Chip(
                            label: Text(
                              discount,
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ),
                            deleteIcon: const Icon(Icons.close),
                            onDeleted: () =>
                                controller.toggleDiscount(discount),
                          ),
                        )
                        .toList(),
                  ),
              ],
            )),
      );
    },
  );
}

Widget discountOption(FilterController controller, String percentage) {
  String discountText = "$percentage ${"discount".tr}";
  return Obx(() => GestureDetector(
        onTap: () => controller.toggleDiscount(discountText),
        child: Row(
          children: [
            Checkbox(
              value: controller.selectedDiscounts.contains(discountText),
              activeColor: Colors.black,
              onChanged: (bool? value) =>
                  controller.toggleDiscount(discountText),
            ),
            Text(
              discountText,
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
