import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/filter/filter_controller.dart';
import 'package:bolver/view/home/filter/discount_size.dart';
import 'package:bolver/view/home/filter/gift_and_offers.dart';
import 'package:bolver/view/home/filter/price.dart';
import 'dart:ui' as ui;
import 'package:bolver/view/home/filter/rating_filter.dart';
import 'package:bolver/view/home/filter/shades.dart';
import 'package:bolver/view/home/filter/sorting.dart';
import 'package:bolver/view/home/filter/trends.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_filter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final FilterController filterController = Get.put(FilterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
            "filters",
            textDirection: Get.locale == 'ar'
                ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
          ).tr(),
          backgroundColor: AppColors.whiteColor,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16, top: 2, bottom: 2),
              child: GestureDetector(
                onTap: () {
                  filterController.resetPrice();
                  filterController.resetRating();
                  filterController.clearSorting();
                  filterController.clearDiscounts();
                  filterController.clearShades();
                  filterController.clearTrends();
                  filterController.clearGiftsOffers();
                },
                child: Text(
                  "reset",
                  style: AppTextstyle.regular.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ).tr(),
              ),
            )
          ]),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                CommonFilter(
                  title: 'price',
                  onTap: () {
                    showPriceFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'sorting',
                  onTap: () {
                    showSortingFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'discount_size',
                  onTap: () {
                    showDiscountFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'shade',
                  onTap: () {
                    showShadeFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'trends',
                  onTap: () {
                    showTrendsFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'free_gifts_and_offers',
                  onTap: () {
                    showGiftsOffersFilterDialog(context);
                  },
                ),
                const Divider(),
                CommonFilter(
                  title: 'rating',
                  onTap: () {
                    showRatingFilterDialog(context);
                  },
                ),
                const Divider(),
              ],
            ),
          ),
          Obx(() {
            return Visibility(
              visible: filterController.selectedFilters.isNotEmpty,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: filterController.selectedFilters.map((filter) {
                    return Chip(
                      label: Text(
                        filter,
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                      onDeleted: () {
                        filterController.removeFilter(filter);
                      },
                      deleteIcon: const Icon(Icons.close, size: 18),
                      /// TODO : 21-02-25 my add code remove
                      backgroundColor: AppColors.greyColor.withOpacity(0.2),
                      // backgroundColor: AppColors.greyColor.withValues(alpha: 0.2),
                    );
                  }).toList(),
                ),
              ),
            );
          }),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
            child: CommonButton(
              title: "display_items",
              ontap: () {},
              bgColor: AppColors.blackColor,
              textColor: AppColors.whiteColor,
              textSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
