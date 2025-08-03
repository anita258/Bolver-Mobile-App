import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  RxBool isCategory = false.obs;
  final categoriesList = List.empty().obs;
  RxBool isProduct = false.obs;
  final productList = List.empty().obs;

  getCategory() async {
    try {
      isCategory.value = true;

      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.categories}");
      debugPrint("categories========$data");

      var result = jsonDecode(data);
      categoriesList.clear();

      // Check if the 'response' and 'data' fields exist in the response
      if (result['data'] != null) {
        var faqData = result['data'];

        // If 'data' is not empty, assign it to faqsList
        if (faqData.isNotEmpty) {
          categoriesList.assignAll(faqData);
        } else {
          debugPrint("No categories found or data is empty.");
        }
      } else {
        debugPrint("Response or data is null.");
      }
      debugPrint("categories length======${categoriesList.length}");
      debugPrint("categories name======${categoriesList[0]["name"]}");
    } catch (e) {
      debugPrint("Exception 1======$e");
    } finally {
      isCategory.value = false;
    }
  }
  

  getCategoryProduct(String id) async {
    try {
      isProduct.value = true;

      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.productByCategory}$id");
      debugPrint("Product========$data");

      var result = jsonDecode(data);
      debugPrint("Product result========$result");
      productList.clear();
      productList.assignAll(result);
    } catch (e) {
      debugPrint("Exception 1======$e");
    } finally {
      isProduct.value = false;
    }
  }

  customInit() async {
    await getCategory();
  }
}
