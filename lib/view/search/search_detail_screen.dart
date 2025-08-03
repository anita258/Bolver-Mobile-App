import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/home/filter/filter_screen.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class SearchDetailScreen extends StatefulWidget {
  final String title;
  const SearchDetailScreen({super.key, required this.title});

  @override
  State<SearchDetailScreen> createState() => _SearchDetailScreenState();
}

class _SearchDetailScreenState extends State<SearchDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.blackColor,
            size: 24,
          ),
        ),
        backgroundColor: AppColors.whiteColor,
        title: Text(
          "“ ${widget.title} ”",
          style: AppTextstyle.semiBold.copyWith(
            fontSize: 18,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 2, bottom: 2),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: AppColors.lightBlueColor,
                border: Border.all(
                  /// TODO : 21-02-25 my add code remove
                  color: AppColors.blackColor.withOpacity(0.05),
                  // color: AppColors.blackColor.withValues(alpha: 0.05),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      const FilterScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "filters",
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 14,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr(),
                      const SizedBox(width: 3),
                      Container(
                        height: 15,
                        width: 15,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              AppImages.filter,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: GridView.builder(
        padding:
            const EdgeInsets.only(left: 16, right: 16, top: 10, bottom: 20),
        itemBuilder: (BuildContext context, int index) {
          return ProductView(
            isFeature: false,
            isNew: false,
            isSpecial: false,
            isFavorite: true,
            isBlack: true,
            ///todo : K.This code has been added because API is not available. If API is available later, it will have to be removed.
            isWishlist: false,
          );
        },
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: Get.height / 1.7,
        ),
      ),
    );
  }
}
