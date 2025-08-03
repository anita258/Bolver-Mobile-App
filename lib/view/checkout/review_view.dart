import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/view/addressBook/address_book.dart';
import 'package:bolver/widgets/common_checkout_order_details.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/address/address_book_controller.dart';
import 'package:bolver/controller/checkout/checkout_controller.dart';
import 'package:bolver/controller/paymentMethods/payment_methods_controller.dart';

class ReviewView extends StatefulWidget {
  const ReviewView({super.key});

  @override
  State<ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends State<ReviewView> {
  final addressBookController = Get.put(AddressBookController());
  final checkoutController = Get.put(CheckoutController());
  final paymentController = Get.put(PaymentMethodsController());
  final cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Obx(() {
          // final selectedIndex =
          //     addressBookController.selectedAddressIndex.value;
          // final address = addressBookController.addresses[selectedIndex];
          // final selectedMethod =
          //     checkoutController.selectedShippingMethod.value;
          // final shippingMethod =
          //     checkoutController.shippingMethods[selectedMethod];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SHIPPING DETAILS
              Container(
                color: AppColors.lightPinkColor,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Shipping Details",
                      style: AppTextstyle.semiBold.copyWith(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const AddressBookScreen());
                      },
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text(
                              "Edit",
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 14,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 18,
                              width: 18,
                              child: Image.asset(AppImages.edit))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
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
                          addressBookController
                              .addresses.first['contact_person_name']!,
                          style: AppTextstyle.semiBold.copyWith(fontSize: 14),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.lightGreyColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            addressBookController
                                .addresses.first['address_type']!,
                            style: AppTextstyle.regular.copyWith(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Image.asset(AppImages.location),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            addressBookController.addresses.first['address']!,
                            style: AppTextstyle.regular.copyWith(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Image.asset(AppImages.email),
                        const SizedBox(width: 8),
                        Text(
                          addressBookController.addresses.first['email']!,
                          style: AppTextstyle.regular.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Image.asset(AppImages.phone),
                        const SizedBox(width: 8),
                        Text(
                          addressBookController.addresses.first['phone']!,
                          style: AppTextstyle.regular.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Shipping Method:",
                      style: AppTextstyle.semiBold.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${checkoutController.shippingMethods[checkoutController.selectedShippingMethod.value]['title']} - ${checkoutController.shippingMethods[checkoutController.selectedShippingMethod.value]['cost']}",
                      style: AppTextstyle.regular.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.pinkColor),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        "ESTIMATED DATE OF DELIVERY: ${checkoutController.shippingMethods[checkoutController.selectedShippingMethod.value]['duration']}",
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 14,
                          color: AppColors.pinkColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                color: AppColors.lightPinkColor,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Payment Details",
                      style: AppTextstyle.semiBold.copyWith(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text(
                              "Edit",
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 14,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 18,
                              width: 18,
                              child: Image.asset(AppImages.edit))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: AppColors.whiteColor,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      int selectedIndex = checkoutController.paymentIndex.value;
                      String selectedMethod = checkoutController
                          .paymentMethods[selectedIndex]['name'];

                      if (selectedMethod == "Credit/Debit Card") {
                        final selectedCard = paymentController.savedCards[
                            paymentController.selectedCardIndex.value];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  AppImages.visa,
                                  height: 24,
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "VISA **** **** **** ${selectedCard['lastFour']}",
                                      style: AppTextstyle.regular
                                          .copyWith(fontSize: 14),
                                    ),
                                    Text(
                                      "Expires: ${selectedCard['expiry']}",
                                      style: AppTextstyle.extraLight
                                          .copyWith(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        );
                      } else {
                        return Text(
                          selectedMethod,
                          style: AppTextstyle.regular.copyWith(fontSize: 14),
                        );
                      }
                    }),
                    const SizedBox(height: 12),
                    Text(
                      "Billing Address:",
                      style: AppTextstyle.semiBold.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Obx(() {
                      int selectedIndex = checkoutController.addressIndex.value;
                      String selectedBilling =
                          checkoutController.billingOptions[selectedIndex];

                      return Text(
                        selectedBilling,
                        style: AppTextstyle.regular.copyWith(fontSize: 14),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Container(
                color: AppColors.lightPinkColor,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Ordered Products",
                      style: AppTextstyle.semiBold.copyWith(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text(
                              "Edit",
                              style: AppTextstyle.regular.copyWith(
                                fontSize: 14,
                                color: AppColors.blackColor,
                              ),
                            ),
                          ),
                          SizedBox(
                              height: 18,
                              width: 18,
                              child: Image.asset(AppImages.edit))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: AppColors.whiteColor,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: cartController.cartItems.map((product) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: CartItemView(
                        name: product['name'] ?? 'Unknown Product',
                        price: product['price'] ?? 0.0,
                        quantity: product['quantity'] ?? 1,
                        image: product['image'] ?? '',
                      ),
                    );
                  }).toList(),
                ),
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
                                cartController.subTotal.toStringAsFixed(2),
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
                              cartController.taxAmount.toStringAsFixed(2),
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
                              cartController.shippingCost.toStringAsFixed(2),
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
                        const Text('discount', style: AppTextstyle.regular)
                            .tr(),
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
                    const SizedBox(height: 16),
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
                          padding: EdgeInsets.only(right: 3, left: 5),
                          child: CommonCurrency(),
                        ),
                        Text(
                          (cartController.subTotal +
                                  cartController.taxAmount.value +
                                  cartController.shippingCost.value)
                              .toStringAsFixed(2),
                          style: AppTextstyle.semiBold,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Text(
                  "By proceeding with the payment, I declare that I have read and understood the Privacy Policy as well as accepting the Sales Conditions.",
                  style: AppTextstyle.extraLight
                      .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}
