import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/address/address_book_controller.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/controller/checkout/checkout_controller.dart';
import 'package:bolver/controller/paymentMethods/payment_methods_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/checkout/common_tab.dart';
import 'package:bolver/view/checkout/payment_view.dart';
import 'package:bolver/view/checkout/review_view.dart';
import 'package:bolver/view/checkout/shipping_view.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/signin_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final checkoutController = Get.put(CheckoutController());
  final addressController = Get.put(AddressBookController());
  final paymentController = Get.put(PaymentMethodsController());
  final cartController = Get.put(CartController());
  @override
  void initState() {
    checkoutController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar("checkout"),
      body: storage!.read('token') != null
          ? Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16, right: 16, top: 15, bottom: 15),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonTab(
                          isTrue: checkoutController.tapIndex.value == 0
                              ? true
                              : false,
                          title: "shipping",
                          number: "1",
                          onTap: () {
                            checkoutController.tapIndex.value = 0;
                          },
                        ),
                        CommonTab(
                          isTrue: checkoutController.tapIndex.value == 1
                              ? true
                              : false,
                          title: "payment",
                          number: "2",
                          onTap: () {
                            checkoutController.tapIndex.value = 1;
                          },
                        ),
                        CommonTab(
                          isTrue: checkoutController.tapIndex.value == 2
                              ? true
                              : false,
                          title: "review",
                          number: "3",
                          onTap: () {
                            checkoutController.tapIndex.value = 2;
                          },
                        )
                      ],
                    ),
                  ),
                ),
                Divider(
                  /// TODO : 21-02-25 my add code remove
                  color: AppColors.blackColor.withOpacity(0.1),
                  // color: AppColors.blackColor.withValues(alpha: 0.1),
                  height: 1,
                ),
                Obx(
                  () => checkoutController.tapIndex.value == 0
                      ? const ShippingView()
                      : checkoutController.tapIndex.value == 1
                          ? PaymentView(
                              checkoutController: checkoutController,
                            )
                          : const ReviewView(),
                ),
                Container(
                  height: Get.height / 7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.whiteColor,
                    boxShadow: [
                      BoxShadow(
                        /// TODO : 21-02-25 my add code remove
                        color: AppColors.blackColor.withOpacity(0.08),
                        // color: AppColors.blackColor.withValues(alpha: 0.08),
                        blurRadius: 2,
                        offset: const Offset(0.4, 0.2),
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tr("total_payable_amount"),
                                style: AppTextstyle.regular.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(right: 3),
                                    child: CommonCurrency(),
                                  ),
                                  Text(
                                    (cartController.subTotal +
                                            cartController.taxAmount.value +
                                            cartController.shippingCost.value)
                                        .toStringAsFixed(2),
                                    style: AppTextstyle.semiBold.copyWith(
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Obx(
                            () => CommonButton(
                              title: checkoutController.tapIndex.value == 0
                                  ? "proceed_to_pay"
                                  : "proceed_to_review",
                              ontap: () async {
                                if (checkoutController.tapIndex.value == 0) {
                                  if (addressController.addresses.isEmpty) {
                                    showToast(
                                        message: "Please select address",
                                        color: AppColors.redColor);
                                  } else {
                                    if (checkoutController.tapIndex.value ==
                                        2) {
                                      await paymentController
                                          .addShippingAddress(
                                        billingId:
                                            "${addressController.addresses.first['id']}",
                                      );
                                    } else {
                                      checkoutController.tapIndex.value =
                                          checkoutController.tapIndex.value + 1;
                                    }
                                  }
                                } else {
                                  if (checkoutController.tapIndex.value == 2) {
                                    await paymentController.addShippingAddress(
                                      billingId:
                                          "${addressController.addresses.first['id']}",
                                    );
                                  } else {
                                    checkoutController.tapIndex.value =
                                        checkoutController.tapIndex.value + 1;
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: CommonButton(
                  title: 'login',
                  ontap: () async {
                    Get.offAll(
                      const SigninScreen(),
                      transition: Transition.fadeIn,
                    );
                  },
                ),
              ),
            ),
    );
  }
}
