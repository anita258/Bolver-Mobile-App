import 'dart:convert';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../widgets/common_toast.dart';

class FavoriteController extends GetxController {
  RxBool isViewWishlists = false.obs;
  final viewWishlistsList = List.empty().obs;
  // RxList<ViewWishlistsModel> viewWishlistsList = <ViewWishlistsModel>[].obs;

  getViewWishlists1() async {
    try {
      isViewWishlists.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.viewWishlists}");
      debugPrint("view Wishlists========$data");
      var result = jsonDecode(data);
      viewWishlistsList.clear();
      if (result['productFullInfo'].isNotEmpty) {
        viewWishlistsList.assignAll(result['productFullInfo']);
      }
      debugPrint("view Wishlists List length======${viewWishlistsList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isViewWishlists.value = false;
    }
  }

  getViewWishlists() async {
    try {
      isViewWishlists.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.viewWishlists}");

      debugPrint("view Wishlists========$data");
      debugPrint(
          "url=====>${"${AppConstants.endPoint}${AppConstants.viewWishlists}"}");

      var result = jsonDecode(data);
      viewWishlistsList.clear();

      if (result is List) {
        for (var item in result) {
          if (item['productFullInfo'] != null) {
            var productFullInfo = item['productFullInfo'];
            // Ensure category_ids is properly parsed
            if (productFullInfo['category_ids'] is String) {
              productFullInfo['category_ids'] =
                  jsonDecode(productFullInfo['category_ids']);
            }
            viewWishlistsList.add(productFullInfo);
            debugPrint("name====>${item['productFullInfo']["name"]}");
          }
        }
      }

      debugPrint("view Wishlists List length======${viewWishlistsList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isViewWishlists.value = false;
    }
  }

  addToWishlists(String productId) async {
    try {
      showLoadingDialog();

      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.addWishlists}",
        body: {"product_id": productId},
      );

      debugPrint("Response=========$data");

      // Check if data is already a Map<String, dynamic>
      Map<String, dynamic> response;
      if (data is String) {
        response = jsonDecode(data);
      } else {
        response = data;
      }

      hideLoadingDialog();

      if (response['message'] == 'successfully added!') {
        showToast(
            message: tr("${response['message']}"), color: AppColors.greenColor);
        Get.back();
        await getViewWishlists();
      } else {
        showToast(message: "${response['message']}", color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  deleteFromWishlists(String? productId) async {
    try {
      showLoadingDialog();
      var data = await RestServices.deleteDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.deleteFromWishlists}",
        body: {"product_id": productId},
      );

      debugPrint("Response=========$data");
      // Check if data is already a Map<String, dynamic>
      var response = jsonDecode(data);

      hideLoadingDialog();

      if (response['message'] == 'Successfully removed!') {
        showToast(
            message: tr("${response['message']}"), color: AppColors.greenColor);
        Get.back();
        getViewWishlists();
      } else {
        showToast(message: "${response['message']}", color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  customInit() async {
    await getViewWishlists();
  }
}
