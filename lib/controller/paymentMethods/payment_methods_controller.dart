import 'dart:async';
import 'dart:convert';

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/view/bottom_bar.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentMethodsController extends GetxController {
  var selectedCardIndex = 0.obs;

  var savedCards = <Map<String, String>>[
    {"lastFour": "1234", "expiry": "02/26", "icon": AppImages.visa},
    {"lastFour": "5678", "expiry": "05/27", "icon": AppImages.mastercard},
    {"lastFour": "9101", "expiry": "08/28", "icon": AppImages.visa}
  ].obs;

  void selectCard(int index) {
    selectedCardIndex.value = index;
    debugPrint("Selected Card Index: $selectedCardIndex");
  }

  void deleteCard(int index) {
    if (index < savedCards.length) {}
  }

  Future<void> openUrl(String url) async {
    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  addShippingAddress({
    required String billingId,
  }) async {
    print("Billing Id====${billingId}");
    try {
      showLoadingDialog();
      var data = await RestServices.putDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.addShippingMethod}",
        body: {
          "billing_address_id": billingId,
        },
      );
      debugPrint("Response====???=====$data");
      hideLoadingDialog();
      var result = jsonDecode(data);
      debugPrint("Response====??result?=====$result");
      // if (result != null) {
      //   await openUrl(result['redirect_link']);
      // }

      if (result['errors'] == null) {
        debugPrint("date======$data");
        await getShippingMethod();
      } else {
        showToast(
            message: "${result['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      // hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  getShippingMethod() async {
    try {
      showLoadingDialog();
      var data = await RestServices.postDioWithoutBodyHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.checkout}",
      );
      debugPrint("Response====???=====$data");
      hideLoadingDialog();
      var result = jsonDecode(data);
      debugPrint("Response====??result?=====$result");
      // if (result != null) {
      //   await openUrl(result['redirect_link']);
      // }

      if (result['errors'] == null) {
        debugPrint("date======$result");
        await makePayment(
          payload: {
            "payment_method": "${result['data']['payment_method']}",
            "payment_platform": "${result['data']['payment_platform']}",
            "payment_request_from": "${result['data']['payment_request_from']}",
            "customer_id": "${result['data']['customer_id']}",
            "is_guest": "${result['data']['is_guest']}",
            "order_note": "${result['data']['order_note']}",
            "address_id": "${result['data']['address_id']}",
            "billing_address_id": "${result['data']['billing_address_id']}",
            "shipping_method": "${result['data']['shipping_method']}",
          },
        );
      } else {
        showToast(
            message: "${result['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      // hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  makePayment({
    required Map<String, dynamic> payload,
  }) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.digitalPayment}",
        body: payload,
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();
      var result = jsonDecode(data);
      if (result != null) {
        await openUrl(result['redirect_link']).whenComplete(() {
          Timer(const Duration(seconds: 4), () {
            Get.offAll(
              const BottomBar(),
              transition: Transition.fadeIn,
            );
          });
        });
      }

      if (result['errors'] == null) {
        debugPrint("date======$data");
      } else {
        showToast(
            message: "${result['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      //hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }
}
