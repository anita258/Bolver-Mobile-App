import 'dart:convert';

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/config/app_images.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../utils/rest_service.dart';
import '../../widgets/common_toast.dart';
import '../../widgets/loading_dialog.dart';

class OrderController extends GetxController {
  RxInt selectedTabIndex = 0.obs;
  RxBool isOngoingOrders = false.obs;
  RxBool isCompletedOrders = false.obs;
  RxBool isTrackOrderStatus = false.obs;
  final ongoingOrdersList = List.empty().obs;
  final completedOrdersList = List.empty().obs;
  final trackOrderStatusList = List.empty().obs;

  RxDouble rating = 0.0.obs;
  TextEditingController reviewController = TextEditingController();

  //ongoing orders
  getOngoingOrders() async {
    try {
      isOngoingOrders.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.ongoingOrders}");
      debugPrint("Ongoing Orders========$data");
      var result = jsonDecode(data);
      ongoingOrdersList.clear();
      if (result['orders'].isNotEmpty) {
        ongoingOrdersList.assignAll(result['orders']);
      }
      debugPrint("Ongoing Orders length======${ongoingOrdersList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isOngoingOrders.value = false;
    }
  }

  //completed orders
  getCompletedOrders() async {
    try {
      isCompletedOrders.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.completedOrders}");
      debugPrint("Category========$data");
      var result = jsonDecode(data);
      completedOrdersList.clear();
      if (result['orders'].isNotEmpty) {
        completedOrdersList.assignAll(result['orders']);
      }
      debugPrint("category length======${completedOrdersList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isCompletedOrders.value = false;
    }
  }


  getTrackOrderStatus1() async {
    try {
      isTrackOrderStatus.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.trackOrderStatus}");
      debugPrint("Ongoing Orders========$data");
      var result = jsonDecode(data);
      trackOrderStatusList.clear();
      if (result.isNotEmpty) {
        trackOrderStatusList.assignAll(result);
      }
      debugPrint("Ongoing Orders length======${trackOrderStatusList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isTrackOrderStatus.value = false;
    }
  }

  getTrackOrderStatus(int orderId) async {
    try {
      isTrackOrderStatus.value = true;

      // Construct API URL with order_id parameter
      String url = "${AppConstants.endPoint}${AppConstants.trackOrderStatus}?order_id=$orderId";

      var data = await RestServices.getDioHttpMethod(url: url);
      debugPrint("Track Order Response: $data");

      var result = jsonDecode(data);

      // Clear old data
      trackOrderStatusList.clear();

      if (result != null && result.isNotEmpty) {
        // Since the response is a single object, store it in a list
        trackOrderStatusList.assignAll([result]);
      }

      debugPrint("Track Order List Length: ${trackOrderStatusList.length}");
    } catch (e) {
      debugPrint("Exception: $e");
    } finally {
      isTrackOrderStatus.value = false;
    }
  }


  writeReview(String? productId,String? orderId,String? comment,String? rating) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.writeReview}",
        body: {
          "product_id": productId, // Convert to String
          "order_id": orderId, // Convert to String
          "comment": comment,
          "rating": rating // Convert to String
        },
      );

      debugPrint("Response=========$data");
      hideLoadingDialog();
      // Ensure `data` is a valid JSON string before decoding
      Map<String, dynamic> response = jsonDecode(data);
      if (response['errors'] == null) {
        showToast(
          message: tr("${response['message']}"),
          color: AppColors.greenColor,
        );
        reviewController.clear();
        Get.back();
        getCompletedOrders();
      } else {
        showToast(
          message: "${response['errors']['message']}",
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


  updateReview(String? productId,String? orderId,String? comment,String? rating,String? id) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.updateReview}",
        body: {
          "product_id": productId,
          "order_id": orderId,
          "comment": comment,
          "rating": rating,
          "id": id,
        },
      );

      debugPrint("Response=========$data");
      hideLoadingDialog();

      // Ensure `data` is a valid JSON string before decoding
      Map<String, dynamic> response = jsonDecode(data);

      if (response['errors'] == null) {
        showToast(
          message: tr("${response['message']}"),
          color: AppColors.greenColor,
        );
        Get.back();
        getCompletedOrders();
      } else {
        showToast(
          message: "${response['errors']['message']}",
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
    await getOngoingOrders();
    await getCompletedOrders();
    await getTrackOrderStatus(100001);
  }
}
