import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/controller/home/offer_controller.dart';
import 'package:bolver/view/home/horizontal_banner.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_banner.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  final offerController = Get.put(OfferController());
  final homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'offer',
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          SizedBox(
            height: 40,
            width: Get.width,
            child: ListView.builder(
              itemCount: 4,
              padding:
                  const EdgeInsets.only(left: 16, right: 2, top: 2, bottom: 2),
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                return Obx(
                  () => GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      offerController.index.value = index;
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            /// TODO : 21-02-25 my add code remove
                            color: AppColors.pinkColor.withOpacity(0.8),
                            // color: AppColors.pinkColor.withValues(alpha: 0.8),
                          ),
                          color: offerController.index.value == index
                          /// TODO : 21-02-25 my add code remove
                              ? AppColors.pinkColor.withOpacity(0.8)
                              // ? AppColors.pinkColor.withValues(alpha: 0.8)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14, right: 14),
                            child: Text(
                              index == 0
                                  ? 'makeup'.toUpperCase()
                                  : index == 1
                                      ? 'accessories'.toUpperCase()
                                      : 'skincare'.toUpperCase(),
                              style: AppTextstyle.semiBold.copyWith(
                                fontSize: 14,
                                color: offerController.index.value == index
                                    ? AppColors.whiteColor
                                /// TODO : 21-02-25 my add code remove
                                    : AppColors.pinkColor.withOpacity(0.8),
                                    // : AppColors.pinkColor.withValues(alpha: 0.8),
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                          bottom: 20, left: 16, right: 16),
                      child: SizedBox(
                        height: Get.height / 4,
                        child: Swiper(
                          autoplay: true,
                          itemBuilder: (BuildContext context, int index) {
                            return Image.asset(
                              AppImages.f1,
                              fit: BoxFit.fill,
                            );
                          },
                          itemCount: 3,
                          pagination: const SwiperPagination(),
                          //  control: const SwiperControl(),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 128,
                      width: Get.width,
                      child: ListView.builder(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: CommonBanner(
                              width: Get.width / 1.8,
                              image: AppImages.f1,
                              height: 160,
                            ),
                          );
                        },
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 20, bottom: 20),
                      child: HorizontalBanner(
                        height: 218,
                        list: [],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
