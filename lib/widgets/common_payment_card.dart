import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CommonPaymentCard extends StatelessWidget {
  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;

  const CommonPaymentCard({
    super.key,
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
  });

  String formatCardNumber(String cardNumber) {
    cardNumber = cardNumber.replaceAll(' ', '');
    String formatted = '';
    for (int i = 0; i < cardNumber.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted += '     ';
      }
      formatted += cardNumber[i];
    }
    return formatted;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 353,
      height: 207,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(9.2),
        ),
        gradient: LinearGradient(
          colors: [
            Color(0xFF9F7BE5),
            Color(0xFF4D3DB3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
            child: Image.asset(
              AppImages.visaWhite,
              width: 48.29,
              height: 45.99,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              formatCardNumber(cardNumber),
              style: AppTextstyle.bold.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.whiteColor,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'card_holder',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 13.8,
                        fontWeight: FontWeight.w300,
                        color: AppColors.whiteColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                    const SizedBox(height: 6),
                    Text(
                      cardHolderName,
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 18.4,
                        fontWeight: FontWeight.w400,
                        color: AppColors.whiteColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'expires',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 13.8,
                        fontWeight: FontWeight.w300,
                        color: AppColors.whiteColor,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                    const SizedBox(height: 6),
                    Center(
                      child: Text(
                        expiryDate,
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 16.1,
                          fontWeight: FontWeight.w400,
                          color: AppColors.whiteColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
