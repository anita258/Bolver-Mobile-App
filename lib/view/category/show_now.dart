import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:card_swiper/card_swiper.dart';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShopNow extends StatelessWidget {
  const ShopNow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height / 3.5,
      width: Get.width,
      child: Swiper(
        autoplay: true,
        itemBuilder: (BuildContext context, int index) {
          return Stack(
            children: [
              Image.asset(
                AppImages.d1,
                fit: BoxFit.fill,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Bolver Lipsticks!",
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 24,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Celebrate Beauty with Bolver\nLipsticks - Buy One, Get One\nHalf Price!",
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 12,
                        color: AppColors.lightBlackColor,
                        height: 1.5,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {},
                      child: Container(
                        height: 40,
                        width: Get.width / 2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: AppColors.shopPinkColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'shop_now',
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 14,
                                  color: AppColors.lightBlackColor,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ).tr(),
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.arrow_forward,
                                size: 24,
                                color: AppColors.blackColor,
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          );
        },
        itemCount: 3,
        pagination: const SwiperPagination(),
        //  control: const SwiperControl(),
      ),
    );
  }
}
