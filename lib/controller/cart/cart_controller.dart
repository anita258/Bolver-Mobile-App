import 'dart:convert';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:bolver/widgets/loading_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  RxBool isLoading = false.obs;
  var cartItems = <Map<String, dynamic>>[].obs;
  RxDouble shippingCost = 0.0.obs;
  RxDouble taxAmount = 0.0.obs;
  var isSelectionMode = false.obs;
  var selectedItems = <int>[].obs;
  RxMap<int, bool> isQuantitySelected = <int, bool>{}.obs;
  RxMap<int, int> quantities = <int, int>{}.obs;
  Map<int, String> cartKeys = {};
  void toggleQuantitySelection(int itemId) {
    isQuantitySelected[itemId] = !(isQuantitySelected[itemId] ?? false);
    isQuantitySelected.refresh();
  }

  void toggleSelection(int index) async {
    if (!isSelectionMode.value) {
      isSelectionMode.value = true;
    }

    final cartItem = cartItems[index];
    final itemId = cartItem['id'];

    if (selectedItems.contains(index)) {
      selectedItems.remove(index);
    } else {
      selectedItems.add(index);
    }

    if (selectedItems.isEmpty) {
      isSelectionMode.value = false;
    }

    debugPrint("Selected Item ID: $itemId");

    await selectCartItem(itemId, selectedItems.contains(index));
  }

  Future<void> getCartItems() async {
    try {
      isLoading.value = true;

      var data = await RestServices.getDioHttpMethod(
        url: '${AppConstants.endPoint}${AppConstants.cart}?guest_id=0',
      );

      debugPrint("Raw Cart Data: $data");

      var result = jsonDecode(data);
      cartItems.clear();
      shippingCost.value = 0.0;
      taxAmount.value = 0.0;

      if (result != null && result is List) {
        cartItems.assignAll(result.map((item) {
          final id = item['id'];
          final price = item['price']?.toDouble() ?? 0.0;
          final quantity = item['quantity'] ?? 1;
          final tax = item['tax']?.toDouble() ?? 0.0;
          final shipping = item['shipping_cost']?.toDouble() ?? 0.0;
          taxAmount.value += tax * quantity;
          shippingCost.value += shipping;

          debugPrint("Cart Item: ID=$id, Name=${item['name']}");

          return {
            'id': id,
            'name': item['name'] ?? '',
            'price': price,
            'quantity': quantity,
            'tax': tax,
            'shipping_cost': shipping,
            'image': item['product']?['thumbnail_full_url']?['path'] ?? '',
          };
        }).toList());
      } else {
        debugPrint("Cart is empty.");
      }
    } catch (e) {
      debugPrint("Error getting Cart data $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectCartItem(int itemId, bool isChecked) async {
    try {
      var response = await RestServices.postFormData(
        url: '${AppConstants.endPoint}${AppConstants.selectedCart}',
        body: {
          'ids[]': itemId.toString(),
          'action': isChecked ? 'checked' : 'unchecked',
        },
      );

      debugPrint("Cart Selected items========= $response");
    } catch (e) {
      debugPrint("Error selecting cart item $e");
    }
  }

  Future<void> removeAllCartItems() async {
    if (cartItems.isEmpty) return;

    try {
      var response = await RestServices.deleteDioHttpMethod(
        url: '${AppConstants.endPoint}${AppConstants.removeAll}',
        body: {},
      );

      debugPrint("Removed All Cart Items==== $response");

      cartItems.clear();
      selectedItems.clear();
      isSelectionMode.value = false;

      update();
    } catch (e) {
      debugPrint("Error $e");
    }
  }

  Future<void> removeItem(int index) async {
    int itemId = cartItems[index]['id'];

    try {
      var response = await RestServices.deleteDioHttpMethod(
        url:
            '${AppConstants.endPoint}${AppConstants.removeCartItem}?key=$itemId',
        body: {},
      );

      debugPrint("Removed Item ======= $itemId: $response");

      cartItems.removeAt(index);
      updateSubTotal();
    } catch (e) {
      debugPrint("Error removing  $itemId: $e");
    }
  }

  double get subTotal =>
      cartItems.fold(0.0, (sum, item) {
        final price = item['price'] as double? ?? 0.0;
        final quantity = item['quantity'] as int? ?? 1;
        return sum + (price * quantity);
      }) +
      taxAmount.value +
      shippingCost.value;

  void incrementQuantity(int index) {
    cartItems[index]['quantity'] += 1;
    cartItems.refresh();
    updateSubTotal();
  }

  void decrementQuantity(int index) {
    if (cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity'] -= 1;
      cartItems.refresh();
      updateSubTotal();
    }
  }

  void updateSubTotal() {
    taxAmount.value = cartItems.fold(0.0, (sum, item) {
      final tax = item['tax'] as double? ?? 0.0;
      final quantity = item['quantity'] as int? ?? 1;
      return sum + (tax * quantity);
    });

    shippingCost.value = cartItems.fold(0.0, (sum, item) {
      final shipping = item['shipping_cost'] as double? ?? 0.0;
      return sum + shipping;
    });
  }

  customInit() async {
    await getCartItems();
  }

  addToCart(String id, String quantity) async {
    try {
      showLoadingDialog();
      var data = await RestServices.postFormData(
        url: "${AppConstants.endPoint}${AppConstants.addCart}",
        body: {
          'id': id,
          'quantity': quantity,
        },
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();

      if (data['errors'] == null) {
        debugPrint("date======$data");
        // storage!.write("token", response['token']);

        showToast(message: "${data['message']}", color: AppColors.greenColor);
        String inCartKey = data['in_cart_key'].toString();
        int itemId = int.parse(id);
        cartKeys[itemId] = inCartKey;
        await getCartItems();
      } else {
        showToast(
            message: "${data['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }

  void increaseQuantity(int itemId) async {
    if (cartKeys.containsKey(itemId)) {
      quantities[itemId] = (quantities[itemId] ?? 1) + 1;
      quantities.refresh();
      await updateCartQuantity(itemId, quantities[itemId]!);
    } else {
      debugPrint("Error====== Cannot increase quantity, item not in cart!");
    }
  }

  void decreaseQuantity(int itemId) async {
    if ((quantities[itemId] ?? 1) > 1 && cartKeys.containsKey(itemId)) {
      quantities[itemId] = quantities[itemId]! - 1;
      quantities.refresh();
      await updateCartQuantity(itemId, quantities[itemId]!);
    } else {
      debugPrint("Error====== Cannot decrease quantity, item not in cart!");
    }
  }

  Future<void> updateCartQuantity(int itemId, int quantity) async {
    try {
      showLoadingDialog();
      if (!cartKeys.containsKey(itemId)) {
        debugPrint("Error==== No in_cart_key found for Item ID: $itemId");
        showToast(
            message: "Item not found in cart!", color: AppColors.redColor);
        return;
      }

      String inCartKey = cartKeys[itemId]!.toString();
      var response = await RestServices.putDioHttpMethod(
        url:
            "${AppConstants.endPoint}${AppConstants.updateCart}?key=$inCartKey&quantity=$quantity",
        body: null,
      );

      var result = jsonDecode(response);
      hideLoadingDialog();
      if (result['status'] == 1) {
        debugPrint(
            "Successfully updated quantity for Item ID: $itemId to $quantity");
        showToast(message: result['message'], color: AppColors.greenColor);
      } else {
        debugPrint("Failed to update quantity for Item ID: $itemId");
        showToast(
            message: "Failed to update quantity!", color: AppColors.redColor);
      }
    } catch (e) {
      debugPrint("Error updating quantity for Item ID: $itemId - $e");
      showToast(message: "Something went wrong!", color: AppColors.redColor);
    }
  }

  removeFromCart(String id) async {
    try {
      showLoadingDialog();
      var data = await RestServices.deleteWithoutBodyDioHttpMethod(
        url: "${AppConstants.endPoint}${AppConstants.removeFromCart}$id",
      );
      debugPrint("Response=========$data");
      hideLoadingDialog();
      var response = jsonDecode(data);
      if (response['errors'] == null) {
        debugPrint("date======$data");
        // storage!.write("token", response['token']);

        // showToast(message: tr("account_created"), color: AppColors.greenColor);
      } else {
        showToast(
            message: "${response['errors'][0]['message']}",
            color: AppColors.redColor);
      }
    } catch (e) {
      hideLoadingDialog();
      showToast(message: tr("something_went_wrong"), color: AppColors.redColor);
      debugPrint("Exception is=======$e");
    }
  }
}
