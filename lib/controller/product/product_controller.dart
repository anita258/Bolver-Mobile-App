import 'dart:convert';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  RxBool isLoading = false.obs;
  RxMap<String, dynamic> productDetails = <String, dynamic>{}.obs;
  RxList<dynamic> similarProducts = <dynamic>[].obs;
  RxBool showSplitView = false.obs;

  RxBool showBrightnessOverlay = false.obs;
  RxDouble averageRating = 0.0.obs;
  RxInt totalReviews = 0.obs;
  RxDouble overlayOpacity = 0.0.obs;
  RxDouble originalPrice = 0.0.obs;
  RxDouble discountPrice = 0.0.obs;
  RxDouble finalPrice = 0.0.obs;
  RxDouble brightnessValue = 1.0.obs;
  RxInt colorIndex = 0.obs;
  RxInt stockQuantity = 0.obs;
  RxBool isInStock = false.obs;
  RxDouble shippingFee = 0.0.obs;
  var isAddedToBag = false.obs;
  var quantity = 1.obs;
  RxList<dynamic> firstTwoProducts = <dynamic>[].obs;
  RxList<dynamic> remainingProducts = <dynamic>[].obs;
  void addToBag() {
    isAddedToBag.value = true;
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    } else {
      isAddedToBag.value = false;
    }
  }

  Future<void> getProductDetails(String slug) async {
    try {
      isLoading.value = true;
      var data = await RestServices.getDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.productDetails}/$slug",
      );
      debugPrint("productDetals========$data");
      var result = jsonDecode(data);
      debugPrint("result----$result");

      if (result.containsKey('product')) {
        productDetails.value = result['product'];

        int productId =
            int.tryParse(productDetails['id']?.toString() ?? '0') ?? 0;
        debugPrint(" Product ID===== $productId");

        if (productId > 0) {
          await getSimilarProducts(productId);
        }
        averageRating.value = double.tryParse(
                productDetails['average_rating']?.toString() ?? '0') ??
            0.0;
        totalReviews.value =
            int.tryParse(productDetails['total_reviews']?.toString() ?? '0') ??
                0;
        originalPrice.value =
            double.tryParse(productDetails['unit_price']?.toString() ?? '0') ??
                0.0;
        double discount =
            double.tryParse(productDetails['discount']?.toString() ?? '0') ??
                0.0;
        String discountType = productDetails['discount_type'] ?? 'flat';

        if (discountType == 'percent') {
          discountPrice.value = (originalPrice.value * discount) / 100;
        } else {
          discountPrice.value = discount;
        }
        finalPrice.value = originalPrice.value - discountPrice.value;
        stockQuantity.value =
            int.tryParse(productDetails['current_stock']?.toString() ?? '0') ??
                0;

        isInStock.value = stockQuantity.value > 0;
        shippingFee.value = double.tryParse(
                productDetails['shipping_cost']?.toString() ?? '0') ??
            0.0;
      } else {
        debugPrint(" Product details not found=======");
      }
    } catch (e) {
      debugPrint("Exception $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getSimilarProducts(int productId) async {
    try {
      isLoading.value = true;
      var data = await RestServices.getDioHttpMethod(
        url:
            "${AppConstants.endPoint}${AppConstants.similarProducts}/$productId",
      );
      debugPrint("Similar Products Response===== $data");

      var result = jsonDecode(data);
      debugPrint("Parsed Similar Products===== $result");

      if (result is List) {
        similarProducts.assignAll(result);
        splitSimilarProducts();
        debugPrint("Stored Similar Products===== $similarProducts");
      } else {
        debugPrint("Unexpected response ");
        similarProducts.clear();
      }
    } catch (e) {
      debugPrint("Exception while getting similar products=== $e");
      similarProducts.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void splitSimilarProducts() {
    firstTwoProducts.assignAll(similarProducts.take(2).toList());
    remainingProducts.assignAll(similarProducts.skip(2).toList());
    debugPrint("First Two Products= $firstTwoProducts");
    debugPrint("Remaining Products= $remainingProducts");
  }

  customInit(String slug) async {
    await getProductDetails(slug);
  }
}
