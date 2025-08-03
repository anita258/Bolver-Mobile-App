import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  RxInt tapIndex = 0.obs;
  RxInt paymentIndex = 0.obs;
  RxInt addressIndex = 0.obs;
  RxInt selectedShippingMethod = 0.obs;
  final paymentMethods = List.empty().obs;

  final List<String> billingOptions = [
    "Use my shipping address",
    "Use a different address"
  ];
  final shippingMethods = List.empty().obs;

  RxBool isCheckoutItems = false.obs;
  final checkoutItemsList = List.empty().obs;

  getCheckoutItems() async {
    try {
      isCheckoutItems.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.checkoutItems}");
      //debugPrint("beauty========$data");
      var result = jsonDecode(data);
      checkoutItemsList.clear();
      if (result.isNotEmpty) {
        checkoutItemsList.assignAll(result);
      }
      debugPrint("Checkout Items List======${checkoutItemsList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isCheckoutItems.value = false;
    }
  }

  getPaymentMethod() async {
    try {
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.paymentMethod}");
      //debugPrint("beauty========$data");
      var result = jsonDecode(data);
      paymentMethods.clear();
      if (result.isNotEmpty) {
        paymentMethods.assignAll(result);
      }
      debugPrint("paymentMethods Items List======${paymentMethods}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {}
  }

  getShippingMethod() async {
    try {
      selectedShippingMethod.value = 0;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.getShippingMethod}");
      //debugPrint("beauty========$data");
      var result = jsonDecode(data);
      shippingMethods.clear();
      if (result.isNotEmpty) {
        shippingMethods.assignAll(result);
      }
      debugPrint("shippingMethods Items List======${shippingMethods}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {}
  }

  customInit() async {
    await getCheckoutItems();
    await getPaymentMethod();
    await getShippingMethod();
  }
}
