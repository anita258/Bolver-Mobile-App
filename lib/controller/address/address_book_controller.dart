import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../config/app_colors.dart';
import '../../utils/rest_service.dart';
import '../../widgets/common_toast.dart';
import '../../widgets/loading_dialog.dart';

class AddressBookController extends GetxController {
  int selectedAddressIndex = -1.obs;

  void addAddress(Map<String, String> newAddress) {
    addresses.add(newAddress);
  }

  void editAddress(int index, Map<String, String> updatedAddress) {
    addresses[index] = updatedAddress;
  }

  void deleteAddress(int index) {
    addresses.removeAt(index);
  }

  void selectAddress(int index) {
    selectedAddressIndex = index;
  }

  List addresses = [].obs;
  String addressId = "";
  RxBool isBillingAddress = false.obs;
  final billingAddressList = List.empty().obs;

  getBillingAddress() async {
    try {
      isBillingAddress.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.billingAddress}");
      //debugPrint("beauty========$data");
      var result = jsonDecode(data);
      billingAddressList.clear();
      if (result.isNotEmpty) {
        billingAddressList.assignAll(result);
      }
      debugPrint("billing Address length======${billingAddressList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isBillingAddress.value = false;
    }
  }

  deleteDateBillingAddress(String? addressId) async {
    try {
      showLoadingDialog();
      var data = await RestServices.deleteDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.deleteDateBillingAddress}",
        body: {
          "address_id": addressId,
        },
      );

      debugPrint("Response=========$data");
      hideLoadingDialog();

      var response = jsonDecode(data); // Decode JSON response

      // Ensure `response` is a Map before using it
      if (response is Map<String, dynamic>) {
        if (response['errors'] == null) {
          showToast(
            message: tr(
                "${response['message']}"), // This will show "No such data found!"
            color: AppColors.greenColor,
          );
          getBillingAddress();
        } else {
          showToast(
            message: "${response['errors']['message']}",
            color: AppColors.redColor,
          );
        }
      } else {
        showToast(
          message: tr("Invalid response format"),
          color: AppColors.redColor,
        );
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(
        message: tr("something_went_wrong"),
        color: AppColors.redColor,
      );
      debugPrint("Exception is=======$e");
    }
  }

  customInit() async {
    await getBillingAddress();
  }
}
