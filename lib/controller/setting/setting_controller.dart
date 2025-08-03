import 'dart:convert';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  RxBool isGeneral = true.obs;
  RxBool isSound = true.obs;
  RxBool isVibrate = false.obs;
  RxBool isOffer = true.obs;
  RxBool isDiscount = true.obs;
  RxBool isPromo = true.obs;
  RxBool isNew = false.obs;
  RxBool isService = true.obs;
  RxBool isPayment = false.obs;
  RxBool isUpdate = true.obs;
  RxString data = "".obs;

  getPrivacyDetail(int index) async {
    try {
      //  showLoadingDialog();
      var response = await RestServices.getDioHttpMethod(
        url: index == 2
            ? "${AppConstants.endPoint}${AppConstants.privacyPolicy}en"
            : index == 3
                ? "${AppConstants.endPoint}${AppConstants.returnPolicy}en"
                : index == 4
                    ? "${AppConstants.endPoint}${AppConstants.refundPolicy}en"
                    : index == 5
                        ? "${AppConstants.endPoint}${AppConstants.shippingPolicy}en"
                        : "${AppConstants.endPoint}${AppConstants.cancelPolicy}en",
      );
      debugPrint("Data========$response");
      var result = jsonDecode(response);
      data.value = result['response']['data'];
      debugPrint("Detail========${data.value}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      // hideLoadingDialog();
    }
  }
}
