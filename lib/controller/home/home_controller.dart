import 'dart:convert';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxInt index = 0.obs;
  RxInt isSpecial = 0.obs;
  RxBool isLoading = false.obs;
  RxBool isBeauty = false.obs;
  RxBool isBanner = false.obs;
  RxBool isNewArrival = false.obs;
  RxBool isFeature = false.obs;
  RxBool isWeeklySpecial = false.obs;
  // RxBool isFeatureBanners = false.obs;
  final GlobalKey<ScaffoldState> key = GlobalKey();
  final category = List.empty().obs;
  final beauty = List.empty().obs;
  final banner = List.empty().obs;
  final beautyOffer = List.empty().obs;
  final innerBanner = List.empty().obs;
  final featureList = List.empty().obs;
  final newArrival = List.empty().obs;

  final seasonList = List.empty().obs;

  final weeklySpecialList = List.empty().obs;
  // final featureBannersList = List.empty().obs;

  Future<void> getCategory() async {
    try {
      isLoading.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.homeCategory}");
      // debugPrint("Category========$data");
      var result = jsonDecode(data);
      category.clear();
      if (result['data'].isNotEmpty) {
        category.assignAll(result['data']);
      }
      debugPrint("category length======${category.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> geBeauty() async {
    try {
      isBeauty.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.beautyDiscover}");
      //debugPrint("beauty========$data");
      var result = jsonDecode(data);
      beauty.clear();
      if (result.isNotEmpty) {
        beauty.assignAll(result);
      }
      debugPrint("beauty length======${beauty.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isBeauty.value = false;
    }
  }

  Future<void> getWeeklySpecialProduct() async {
    try {
      isWeeklySpecial.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.weeklySpecial}");
      // debugPrint("weekly Special data========$data");
      var result = jsonDecode(data);
      weeklySpecialList.clear();
      if (result.isNotEmpty) {
        weeklySpecialList.assignAll(result);
      }
      debugPrint("weekly Special List length======${weeklySpecialList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isWeeklySpecial.value = false;
    }
  }

  // getBeautyFeatureBanners() async {
  //   try {
  //     isFeatureBanners.value = true;
  //     var data = await RestServices.getDioHttpMethod(
  //         url: "${AppConstants.endPoint}${AppConstants.beautyFeatureBanners}");
  //     debugPrint("Feature Banners data========$data");
  //     var result = jsonDecode(data);
  //     featureBannersList.clear();
  //     if (result.isNotEmpty) {
  //       featureBannersList.assignAll(result);
  //     }
  //     debugPrint("beauty Feature Banners length======${featureBannersList.length}");
  //   } catch (e) {
  //     debugPrint("Exception======$e");
  //   } finally {
  //     isFeatureBanners.value = false;
  //   }
  // }

  Future<void> getBanners() async {
    try {
      isBanner.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.getBanner}");
      debugPrint("Banner========$data");
      var result = jsonDecode(data);
      banner.clear();
      if (result.isNotEmpty) {
        banner.assignAll(result);
      }

      debugPrint("Banner length======${banner.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isBanner.value = false;
    }
  }

  Future<void> getBeautyBanner() async {
    try {
      isBanner.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.beautyBanner}");
      debugPrint("Banner========$data");
      var result = jsonDecode(data);
      beautyOffer.clear();
      if (result.isNotEmpty) {
        beautyOffer.assignAll(result);
      }
      debugPrint("Banner length======${beautyOffer.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isBanner.value = false;
    }
  }

  Future<void> getInnerBanner() async {
    try {
      isBanner.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.innerBanner}");
      debugPrint("Banner========$data");
      var result = jsonDecode(data);
      innerBanner.clear();
      if (result.isNotEmpty) {
        innerBanner.assignAll(result);
      }
      debugPrint("Banner length======${innerBanner.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isBanner.value = false;
    }
  }

  Future<void> getFeatureProduct() async {
    try {
      isFeature.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.featureProduct}");
      //  debugPrint("v========$data");
      var result = jsonDecode(data);
      featureList.clear();
      if (result.isNotEmpty) {
        featureList.assignAll(result);
      }
      debugPrint("featureList length======${banner.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isFeature.value = false;
    }
  }

  Future<void> getNewArrival() async {
    try {
      isNewArrival.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.newArrival}");
      //   debugPrint("newArrival========$data");
      var result = jsonDecode(data);
      debugPrint("result----$result");
      newArrival.clear();
      if (result.isNotEmpty) {
        newArrival.assignAll(result['products']);
      }
      debugPrint("newArrival length======${newArrival.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isNewArrival.value = false;
    }
  }

  Future<void> getSeasonProduct(String season) async {
    try {
      isFeature.value = true;
      var data = await RestServices.getDioHttpMethod(
          url:
              "${AppConstants.endPoint}${AppConstants.seasonProduct}season=$season");
      debugPrint("v========$data");
      var result = jsonDecode(data);
      seasonList.clear();
      if (result.isNotEmpty) {
        seasonList.assignAll(result);
      }
      debugPrint("seasonList length======${seasonList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isFeature.value = false;
    }
  }

//https://beta.bolverusa.com/api/v1/products/search?guest_id=1&name=brush&limit=10&offset=1
  Future<void> searchByText() async {
    try {
      isNewArrival.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.newArrival}");
      debugPrint("newArrival========$data");
      var result = jsonDecode(data);
      debugPrint("result----$result");
      newArrival.clear();
      if (result.isNotEmpty) {
        newArrival.assignAll(result['products']);
      }
      debugPrint("newArrival length======${newArrival.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isNewArrival.value = false;
    }
  }

  Future<void> customInit() async {
    isLoading.value = true;

    await Future.wait([
      getBanners(),
      getBeautyBanner(),
      getInnerBanner(),
      getCategory(),
      geBeauty(),
      getFeatureProduct(),
      getNewArrival(),
      getSeasonProduct("fall"),
      getWeeklySpecialProduct(),
    ]);

    isLoading.value = false;
  }
}
