import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/widgets/common_flter_dialoge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

void showGiftsOffersFilterDialog(BuildContext context) {
  final FilterController controller = Get.put(FilterController());

  showDialog(
    context: context,
    builder: (context) {
      return CommonFilterDialog(
        title: "gifts_and_offers",
        onApply:
            controller.selectedGiftsOffers.isEmpty ? null : () => Get.back(),
        child: Obx(() => Column(
              children: [
                Column(
                  children: controller.giftsOffersOptions
                      .map((offer) => giftOfferOption(controller, offer))
                      .toList(),
                ),
                const SizedBox(height: 10),
                if (controller.selectedGiftsOffers.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: controller.selectedGiftsOffers
                        .map((offer) => Chip(
                              label: Text(
                                offer,
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                              deleteIcon: const Icon(Icons.close, size: 18),
                              onDeleted: () {
                                controller.toggleGiftOffer(offer);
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

Widget giftOfferOption(FilterController controller, String offer) {
  return Obx(() => GestureDetector(
        onTap: () {
          controller.toggleGiftOffer(offer);
        },
        child: Row(
          children: [
            Checkbox(
              value: controller.selectedGiftsOffers.contains(offer),
              activeColor: Colors.black,
              onChanged: (bool? value) {
                controller.toggleGiftOffer(offer);
              },
            ),
            Text(
              offer,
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
