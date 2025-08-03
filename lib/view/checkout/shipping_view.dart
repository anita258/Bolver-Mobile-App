import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/address/address_book_controller.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/controller/checkout/checkout_controller.dart';
import 'package:bolver/view/addressBook/address_book.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

class ShippingView extends StatefulWidget {
  const ShippingView({super.key});

  @override
  State<ShippingView> createState() => _ShippingViewState();
}

class _ShippingViewState extends State<ShippingView> {
  final addressBookcontroller = Get.put(AddressBookController());
  final checkoutController = Get.put(CheckoutController());
  final CartController controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Shipping To:",
                style: AppTextstyle.semiBold.copyWith(fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => addressBookcontroller.addresses.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      child: Container(
                        color: AppColors.whiteColor,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(AppImages.user),
                                const SizedBox(width: 10),
                                Text(
                                  addressBookcontroller
                                      .addresses.first['contact_person_name']!,
                                  style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                                const SizedBox(width: 20),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                        255, 255, 248, 248),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    addressBookcontroller
                                        .addresses.first['address_type']!,
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      color: AppColors.blackColor,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Image.asset(AppImages.location),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    addressBookcontroller
                                        .addresses.first['address']!,
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackColor,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                    textAlign:
                                        context.locale.languageCode == 'ar'
                                            ? TextAlign.right
                                            : TextAlign.left,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Image.asset(AppImages.email),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    addressBookcontroller
                                        .addresses.first['email']!,
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackColor,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                    textAlign:
                                        context.locale.languageCode == 'ar'
                                            ? TextAlign.right
                                            : TextAlign.left,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Image.asset(AppImages.phone),
                                const SizedBox(width: 8),
                                Text(
                                  addressBookcontroller
                                      .addresses.first['phone']!,
                                  style: AppTextstyle.regular.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.blackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            CommonButton(
                              title: "Change Address",
                              textColor: AppColors.blackColor,
                              bgColor: AppColors.whiteColor,
                              icon: AppImages.edit,
                              isRight: true,
                              ontap: () {
                                Get.to(() => const AddressBookScreen());
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: CommonButton(
                        title: "Select Address",
                        ontap: () {
                          Get.to(
                            () => const AddressBookScreen(isCheckAddress: true),
                            transition: Transition.fadeIn,
                          );
                        },
                      ),
                    ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Shipping Methods:",
                style: AppTextstyle.semiBold.copyWith(fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => checkoutController.shippingMethods.isNotEmpty
                  ? Column(
                      children: List.generate(
                        checkoutController.shippingMethods.length,
                        (index) {
                          final method =
                              checkoutController.shippingMethods[index];
                          return RadioListTile<int>(
                            value: index,
                            groupValue:
                                checkoutController.selectedShippingMethod.value,
                            onChanged: (int? value) {
                              checkoutController.selectedShippingMethod.value =
                                  value!;
                            },
                            activeColor: AppColors.blackColor,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  method['title'],
                                  style: AppTextstyle.regular.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400),
                                ),
                                Row(
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(right: 3),
                                      child: CommonCurrency(),
                                    ),
                                    Text(
                                      method['cost'],
                                      style: AppTextstyle.regular.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            subtitle: Text(
                              method['duration'],
                              style: AppTextstyle.extraLight.copyWith(
                                  fontSize: 10, fontWeight: FontWeight.w400),
                            ),
                          );
                        },
                      ),
                    )
                  : SizedBox(),
            ),
            const Divider(),
            Obx(
              () => checkoutController.shippingMethods.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 20),
                      child: Container(
                        width: 353,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppColors.pinkColor,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "ESTIMATED DATE OF DELIVERY: ${checkoutController.shippingMethods[checkoutController.selectedShippingMethod.value]['duration']}",
                            style: AppTextstyle.regular.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.pinkColor),
                          ),
                        ),
                      ),
                    )
                  : SizedBox(),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order Summery:",
                    style: AppTextstyle.semiBold.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'sub_total',
                          style: AppTextstyle.regular,
                        ).tr(),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(right: 3),
                              child: CommonCurrency(),
                            ),
                            Text(
                              controller.subTotal.toStringAsFixed(2),
                              style: AppTextstyle.regular,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            controller.taxAmount.toStringAsFixed(2),
                            style: AppTextstyle.regular,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            controller.shippingCost.toStringAsFixed(2),
                            style: AppTextstyle.regular,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('discount', style: AppTextstyle.regular).tr(),
                      const Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(right: 3),
                            child: CommonCurrency(),
                          ),
                          Text(
                            '0.00',
                            style: AppTextstyle.regular,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            DottedLine(
              dashLength: 12.9,
              dashGapLength: 10.0,
              lineThickness: 1.5,

              /// TODO : 21-02-25 my add code remove
              dashColor: AppColors.otpGrayColor.withOpacity(0.5),
              // dashColor: AppColors.otpGrayColor.withValues(alpha: 0.5),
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
                        (controller.subTotal +
                                controller.taxAmount.value +
                                controller.shippingCost.value)
                            .toStringAsFixed(2),
                        style: AppTextstyle.semiBold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
