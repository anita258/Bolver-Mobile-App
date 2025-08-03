import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showPriceFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "price",
        child: Obx(
          () => Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "0 ",
                        suffixIcon: CommonCurrency(),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        double parsedValue = double.tryParse(value) ?? 0;
                        controller.minPrice.value = parsedValue;
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "—",
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "364",
                        suffixIcon: CommonCurrency(),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        double parsedValue = double.tryParse(value) ?? 364;
                        controller.maxPrice.value = parsedValue.clamp(0, 500);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.black,
                  inactiveTrackColor: Colors.grey,
                  thumbColor: Colors.black,
                  overlayColor: Colors.black,
                  trackHeight: 3,
                  thumbShape:
                      const RoundSliderThumbShape(enabledThumbRadius: 5),
                ),
                child: RangeSlider(
                  values: RangeValues(
                      controller.minPrice.value, controller.maxPrice.value),
                  min: 0,
                  max: 500,
                  divisions: 50,
                  labels: RangeLabels(
                    "${controller.minPrice.value.toInt()}",
                    "${controller.maxPrice.value.toInt()}",
                  ),
                  onChanged: (values) {
                    controller.updatePrice(values.start, values.end);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Chip(
                label: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 3),
                      child: CommonCurrency(),
                    ),
                    Text(
                      "${controller.minPrice.value.toInt()} - ${controller.maxPrice.value.toInt()}",
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                  ],
                ),
                deleteIcon: const Icon(Icons.close),
                onDeleted: () {
                  controller.resetPrice();
                },
              ),
            ],
          ),
        ),
        onApply: () {
          controller.applyPriceFilter();
          Get.back();
        },
      );
    },
  );
}
