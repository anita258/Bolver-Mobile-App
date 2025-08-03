import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/paymentMethods/payment_methods_controller.dart';
import 'package:bolver/view/paymentMethod/edit_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonPaymentMethods extends StatelessWidget {
  final String lastFourDigits;
  final String expiryDate;
  final String iconPath;
  final bool isSelected;
  final int index;
  final VoidCallback onSelect;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final PaymentMethodsController controller;

  const CommonPaymentMethods({
    super.key,
    required this.lastFourDigits,
    required this.expiryDate,
    required this.iconPath,
    required this.isSelected,
    required this.index,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              /// TODO : 21-02-25 my add code remove
              color: Colors.grey.withOpacity(0.2),
              // color: Colors.grey.withValues(alpha: 0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ListTile(
          leading: Obx(
            () => Radio<int>(
              value: index,
              groupValue: controller.selectedCardIndex.value,
              onChanged: (int? value) {
                if (value != null) {
                  onSelect();
                }
              },
            ),
          ),
          title: Row(
            children: [
              Image.asset(
                iconPath,
              ),
              const Text("   "),
              Text(
                "**** **** **** $lastFourDigits",
                style: AppTextstyle.regular
                    .copyWith(fontSize: 16, fontWeight: FontWeight.w400),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
            ],
          ),
          subtitle: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "expiry",
                    style: AppTextstyle.regular
                        .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ).tr(),
                  Text(
                    " : ",
                    style: AppTextstyle.regular
                        .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                  Text(
                    expiryDate,
                    style: AppTextstyle.regular
                        .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(
                        const EditCardScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                    child: Image.asset(AppImages.editLight),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(AppImages.delete),
                  )
                ],
              ),
            ],
          ),
          tileColor: Colors.white,
        ),
      ),
    );
  }
}
