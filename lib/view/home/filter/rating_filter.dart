import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showRatingFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "rating",
        child: Obx(
          () => Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "1",
                        suffixText: "",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        double parsedValue = double.tryParse(value) ?? 1;
                        controller.minRating.value = parsedValue.clamp(1, 5);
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
                        hintText: "5",
                        suffixText: "",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        double parsedValue = double.tryParse(value) ?? 5;
                        controller.maxRating.value = parsedValue.clamp(1, 5);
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
                      controller.minRating.value, controller.maxRating.value),
                  min: 1,
                  max: 5,
                  divisions: 5,
                  labels: RangeLabels(
                    "${controller.minRating.value.toInt()}",
                    "${controller.maxRating.value.toInt()}",
                  ),
                  onChanged: (values) {
                    controller.updateRating(values.start, values.end);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Chip(
                label: Text(
                  "${controller.minRating.value.toInt()} - ${controller.maxRating.value.toInt()}",
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
                deleteIcon: const Icon(Icons.close),
                onDeleted: () {
                  controller.resetRating();
                },
              ),
            ],
          ),
        ),
        onApply: () {
          controller.applyRatingFilter();

          Get.back();
        },
      );
    },
  );
}
