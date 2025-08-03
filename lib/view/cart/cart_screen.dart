// ignore_for_file: unnecessary_to_list_in_spreads

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/view/checkout/checkout_screen.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_cart.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CartScreen extends StatefulWidget {
  final CartController cartController;

  const CartScreen({super.key, required this.cartController});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    //  widget.cartController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar("shopping_bag"),
      body: storage!.read('token') != null
          ? Obx(
              () => widget.cartController.cartItems.isNotEmpty
                  ? ListView(
                      // padding: const EdgeInsets.all(16.0),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Card(
                                margin: const EdgeInsets.only(bottom: 16.0),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(8),
                                  ),
                                ),
                                color: AppColors.whiteColor,
                                elevation: 1,
                                child: Container(
                                  width: double.infinity,
                                  height: 80,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 20),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0x4DFCFCFC),
                                        Color(0x4DFFB5CC),
                                        Color(0x4DFFFFFF),
                                        Color(0x4DFFB5CC),
                                      ],
                                      stops: [-0.5638, 0.1264, 0.7949, 1.5927],
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(8),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        AppImages.gift,
                                        width: 30,
                                        height: 30,
                                      ),
                                      const SizedBox(width: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'shop_for_200_more_and_get_a',
                                            style:
                                                AppTextstyle.regular.copyWith(
                                              fontSize: 14,
                                              color: AppColors.blackColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            textDirection: Get.locale == 'ar'
                                                ? ui.TextDirection.rtl
                                                : ui.TextDirection.ltr,
                                          ).tr(),
                                          const SizedBox(width: 5),
                                          Text(
                                            "free_gift",
                                            style:
                                                AppTextstyle.regular.copyWith(
                                              fontSize: 14,
                                              color: AppColors.pinkColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            textDirection: Get.locale == 'ar'
                                                ? ui.TextDirection.rtl
                                                : ui.TextDirection.ltr,
                                          ).tr(),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        '${widget.cartController.cartItems.length}',
                                        style: AppTextstyle.bold
                                            .copyWith(fontSize: 14),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'item(s)_in_your_bag',
                                        style: AppTextstyle.regular
                                            .copyWith(fontSize: 14),
                                        textDirection: Get.locale == 'ar'
                                            ? ui.TextDirection.rtl
                                            : ui.TextDirection.ltr,
                                      ).tr(),
                                    ],
                                  ),
                                  Obx(() => widget
                                          .cartController.isSelectionMode.value
                                      ? TextButton(
                                          onPressed: () {
                                            widget.cartController
                                                .removeAllCartItems();
                                          },
                                          child: Text(
                                            "Remove All",
                                            style: AppTextstyle.bold.copyWith(
                                              fontSize: 14,
                                              color: Colors.red,
                                            ),
                                          ),
                                        )
                                      : const SizedBox()),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ...widget.cartController.cartItems
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final item = entry.value;

                                return GestureDetector(
                                  onLongPress: () {
                                    widget.cartController
                                        .toggleSelection(index);
                                  },
                                  child: Obx(() => Row(
                                        children: [
                                          if (widget.cartController
                                              .isSelectionMode.value)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 10),
                                              child: Obx(() => Checkbox(
                                                    value: widget.cartController
                                                        .selectedItems
                                                        .contains(index),
                                                    onChanged: (bool? value) {
                                                      widget.cartController
                                                          .toggleSelection(
                                                              index);
                                                    },
                                                  )),
                                            ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                CartItem(
                                                  name: item['name'] as String,
                                                  price:
                                                      item['price'] as double,
                                                  quantity:
                                                      item['quantity'] as int,
                                                  image:
                                                      item['image'] as String,
                                                  onIncrement: () async {
                                                    widget.cartController
                                                        .incrementQuantity(
                                                            index);
                                                    await widget.cartController
                                                        .addToCart(
                                                            "${item['id']}",
                                                            "${item['quantity']}");
                                                  },
                                                  onDecrement: () async {
                                                    widget.cartController
                                                        .decrementQuantity(
                                                            index);
                                                    await widget.cartController
                                                        .addToCart(
                                                            "${item['id']}",
                                                            "${item['quantity']}");
                                                  },
                                                  onRemove: () => widget
                                                      .cartController
                                                      .removeItem(index),
                                                ),
                                                Divider(
                                                  color: AppColors.otpGrayColor
                                                      .withOpacity(0.5),
                                                  thickness: 0.5,
                                                ),
                                                const SizedBox(height: 10),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )),
                                );
                              }).toList(),
                              const SizedBox(height: 32),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(
                                    () => Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'sub_total',
                                          style: AppTextstyle.regular,
                                        ).tr(),
                                        Row(
                                          children: [
                                            const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 3),
                                              child: CommonCurrency(),
                                            ),
                                            Text(
                                              widget.cartController.subTotal
                                                  .toStringAsFixed(2),
                                              style: AppTextstyle.regular,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'taxes',
                                        style: AppTextstyle.regular,
                                      ).tr(),
                                      Row(
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(right: 3),
                                            child: CommonCurrency(),
                                          ),
                                          Text(
                                            widget.cartController.taxAmount
                                                .toStringAsFixed(2),
                                            style: AppTextstyle.regular,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text('shipping_charges',
                                              style: AppTextstyle.regular)
                                          .tr(),
                                      Row(
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(right: 3),
                                            child: CommonCurrency(),
                                          ),
                                          Text(
                                            widget.cartController.shippingCost
                                                .toStringAsFixed(2),
                                            style: AppTextstyle.regular,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            ],
                          ),
                        ),
                        DottedLine(
                          dashLength: 12.9,
                          dashGapLength: 10.0,
                          lineThickness: 1.5,
                          dashColor: AppColors.otpGrayColor.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'total_payment',
                                style: AppTextstyle.semiBold,
                              ).tr(),
                              Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(right: 3, left: 3),
                                    child: CommonCurrency(),
                                  ),
                                  Text(
                                    (widget.cartController.subTotal +
                                            widget.cartController.taxAmount
                                                .value +
                                            widget.cartController.shippingCost
                                                .value)
                                        .toStringAsFixed(2),
                                    style: AppTextstyle.semiBold,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 10.0),
                          child: ElevatedButton(
                            onPressed: () {
                              Get.to(
                                const CheckoutScreen(),
                                transition: Transition.rightToLeft,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              minimumSize: const Size(double.infinity, 48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'proceed_to_checkout',
                              style: const TextStyle(color: Colors.white),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Text(
                            "Cart is empty",
                            style: AppTextstyle.regular.copyWith(
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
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
