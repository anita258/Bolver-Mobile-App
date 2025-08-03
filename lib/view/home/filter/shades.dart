import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showShadeFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "shade",
        onApply: () {
          if (controller.selectedShades.isNotEmpty) {
            Get.back();
          }
        },
        child: Obx(() => Column(
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: List.generate(
                    controller.shadeOptions.length,
                    (index) =>
                        shadeOption(controller, controller.shadeOptions[index]),
                  ),
                ),
                const SizedBox(height: 10),
                if (controller.selectedShades.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: controller.selectedShades
                        .map((shade) => Chip(
                              label: Text(
                                shade,
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                              deleteIcon: const Icon(Icons.close, size: 18),
                              onDeleted: () {
                                controller.toggleShade(shade);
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

Widget shadeOption(FilterController controller, Map<String, dynamic> shade) {
  String name = shade['name'];
  Color color = shade['color'];

  return GestureDetector(
    onTap: () => controller.toggleShade(name),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              /// TODO : 21-02-25 my add code remove
              color: Colors.black.withOpacity(0.2),
              // color: Colors.black.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: controller.selectedShades.contains(name)
              ? const Icon(Icons.check, color: Colors.white, size: 20)
              : null,
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: const TextStyle(fontSize: 12),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ),
      ],
    ),
  );
}
