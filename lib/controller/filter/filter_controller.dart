import 'package:bolver/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  var minPrice = 0.0.obs;
  var maxPrice = 364.0.obs;
  var minRating = 1.0.obs;
  var maxRating = 5.0.obs;
  RxDouble selectedMinPrice = 0.0.obs;
  RxDouble selectedMaxPrice = 500.0.obs;
  RxDouble selectedMinRating = 1.0.obs;
  RxDouble selectedMaxRating = 5.0.obs;

  var selectedSorting = "Best sellers".obs;

  var selectedDiscounts = <String>[].obs;

  void updatePrice(double min, double max) {
    minPrice.value = min;
    maxPrice.value = max;
  }

  void applyPriceFilter() {
    selectedMinPrice.value = minPrice.value;
    selectedMaxPrice.value = maxPrice.value;
  }

  void resetPrice() {
    minPrice.value = 0;
    maxPrice.value = 500;
    selectedMinPrice.value = 0;
    selectedMaxPrice.value = 500;
  }

  void updateRating(double min, double max) {
    minRating.value = min;
    maxRating.value = max;
  }

  void resetRating() {
    minRating.value = 1;
    maxRating.value = 5;
  }

  void updateSorting(String sorting) {
    selectedSorting.value = sorting;
  }

  void clearSorting() {
    selectedSorting.value = "";
  }

  void applySortingFilter() {
    if (selectedSorting.value.isNotEmpty) {
      debugPrint("Applying sorting: ${selectedSorting.value}");
    }
  }

  void applyDiscountFilter() {
    if (selectedDiscounts.isNotEmpty) {
      debugPrint("Applying sorting: $selectedDiscounts");
    }
  }

  void applyShadeFilter() {
    if (selectedShades.isNotEmpty) {
      debugPrint("Applying sorting: $selectedShades");
    }
  }

  void applyTrendsFilter() {
    if (selectedTrends.isNotEmpty) {
      debugPrint("Applying sorting: $selectedShades");
    }
  }

  void applyGiftsAndOffersFilter() {
    if (selectedGiftsOffers.isNotEmpty) {
      debugPrint("Applying sorting: $selectedShades");
    }
  }

  void applyRatingFilter() {
    selectedMinRating.value = minRating.value;
    selectedMaxRating.value = maxRating.value;
  }

  void toggleDiscount(String discount) {
    if (selectedDiscounts.contains(discount)) {
      selectedDiscounts.remove(discount);
    } else {
      selectedDiscounts.add(discount);
    }
  }

  RxList<String> get selectedFilters => [
        if (selectedSorting.value.isNotEmpty)
          "Sorting: ${selectedSorting.value}",
        if (selectedMinPrice.value > 0 || selectedMaxPrice.value < 500)
          "Price: ${selectedMinPrice.value} - ${selectedMaxPrice.value}",
        if (minRating.value > 1 || maxRating.value < 5)
          "Rating: ${minRating.value} - ${maxRating.value}",
        ...selectedDiscounts,
        ...selectedShades,
        ...selectedTrends,
        ...selectedGiftsOffers,
      ].obs;

  void removeFilter(String filter) {
    if (filter.contains("Sorting")) clearSorting();
    if (filter.contains("Price")) resetPrice();
    if (filter.contains("Rating")) resetRating();
    selectedDiscounts.remove(filter);
    selectedShades.remove(filter);
    selectedTrends.remove(filter);
    selectedGiftsOffers.remove(filter);
  }

  void clearDiscounts() {
    selectedDiscounts.clear();
  }

  void clearShades() {
    selectedShades.clear();
  }

  var selectedShades = <String>[].obs;

  final List<Map<String, dynamic>> shadeOptions = [
    {"name": "black_color", "color": AppColors.blackColor},
    {"name": "blue_color", "color": AppColors.blueColor},
    {"name": "brown_color", "color": AppColors.brownColor},
    {"name": "red_color", "color": AppColors.redColor},
    {"name": "burgundy_color", "color": AppColors.burgundy},
    {"name": "pink_color", "color": AppColors.pinkColor},
    {"name": "purple_color", "color": AppColors.purpleColor},
    {"name": "carol_color", "color": AppColors.carol},
    {"name": "gold_color", "color": AppColors.amber},
    {"name": "orange_color", "color": AppColors.orangeColor},
    {"name": "green_color", "color": AppColors.greenColor},
    {"name": "silver_color", "color": AppColors.greyColor},
    {"name": "transparent_color", "color": AppColors.whiteColor},
  ];

  void toggleShade(String shade) {
    if (selectedShades.contains(shade)) {
      selectedShades.remove(shade);
    } else {
      selectedShades.add(shade);
    }
  }

  var selectedTrends = <String>[].obs;

  final List<String> trendOptions = [
    "grunge_makeup",
    "neon_makeup",
    "one_product_look",
    "shimmer_makeup",
  ];

  void toggleTrend(String trend) {
    if (selectedTrends.contains(trend)) {
      selectedTrends.remove(trend);
    } else {
      selectedTrends.add(trend);
    }
  }

  void clearTrends() {
    selectedTrends.clear();
  }

  var selectedGiftsOffers = <String>[].obs;

  final List<String> giftsOffersOptions = [
    "free_delivery",
    "freebies",
    "new_arrivals",
    "special_offers",
  ];

  void toggleGiftOffer(String offer) {
    if (selectedGiftsOffers.contains(offer)) {
      selectedGiftsOffers.remove(offer);
    } else {
      selectedGiftsOffers.add(offer);
    }
  }

  void clearGiftsOffers() {
    selectedGiftsOffers.clear();
  }
}
