import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OfferController extends GetxController {
  RxInt index = 0.obs;
  RxBool isProduct = false.obs;
  final bannerProduct = List.empty().obs;
  getBannerProduct(int id) async {
    debugPrint(
        "Url???${AppConstants.endPoint}${AppConstants.beautyBanner}/$id?guest_id=1");
    try {
      isProduct.value = true;
      var data = await RestServices.getDioHttpMethod(
          url:
              "${AppConstants.endPoint}${AppConstants.beautyBanner}/$id?guest_id=1");
      var result = jsonDecode(data);
      bannerProduct.clear();
      if (result.isNotEmpty) {
        bannerProduct.assignAll(result[0]);
      }
      debugPrint("Banner Product====???==$bannerProduct");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isProduct.value = false;
    }
  }
}
