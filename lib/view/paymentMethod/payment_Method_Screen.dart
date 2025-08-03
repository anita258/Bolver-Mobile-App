// ignore_for_file: file_names

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/paymentMethods/payment_methods_controller.dart';
import 'package:bolver/widgets/common_payment_methods.dart';
import 'dart:ui' as ui;

class PaymentMethodsScreen extends StatelessWidget {
  final PaymentMethodsController controller =
      Get.put(PaymentMethodsController());

  PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'payment_method',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'save_card',
              style: AppTextstyle.regular
                  .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ).tr(),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.savedCards.length + 1,
                  itemBuilder: (context, index) {
                    if (index == controller.savedCards.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: GestureDetector(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'add_new',
                                  style: AppTextstyle.semiBold.copyWith(
                                      fontSize: 16,
                                      color: AppColors.blackColor,
                                      fontWeight: FontWeight.w400),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ).tr(),
                                const SizedBox(
                                  width: 10,
                                ),
                                Image.asset(
                                  AppImages.add,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    var card = controller.savedCards[index];
                    return CommonPaymentMethods(
                      index: index,
                      lastFourDigits: card["lastFour"]!,
                      expiryDate: card["expiry"]!,
                      iconPath: card["icon"]!,
                      isSelected: controller.selectedCardIndex.value == index,
                      onSelect: () => controller.selectCard(index),
                      onEdit: () {},
                      onDelete: () => controller.deleteCard(index),
                      controller: controller,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
