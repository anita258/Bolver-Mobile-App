import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  final notification = List.empty().obs;
  RxBool isNotification = false.obs;
  getNotification() async {
    try {
      isNotification.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.notification}");
      var result = jsonDecode(data);
      notification.clear();
      if (result.isNotEmpty) {
        notification.assignAll(result);
      }
      debugPrint("Banner Product====???==$notification");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isNotification.value = false;
    }
  }
}
