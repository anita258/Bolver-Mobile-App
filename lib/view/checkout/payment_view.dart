import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/checkout/checkout_controller.dart';
import 'package:bolver/controller/paymentMethods/payment_methods_controller.dart';
import 'package:bolver/view/paymentMethod/payment_Method_Screen.dart';
import 'package:bolver/widgets/common_payment_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentView extends StatefulWidget {
  final CheckoutController checkoutController;
  const PaymentView({super.key, required this.checkoutController});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  final TextEditingController giftCardNumberController =
      TextEditingController();
  final TextEditingController securityCodeController = TextEditingController();
  final paymentController = Get.put(PaymentMethodsController());

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(
        () => ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            _buildSectionTitle("Choose Payment Method:"),
            _buildPaymentMethodOptions(),
            const SizedBox(height: 30),
            _buildSectionTitle("Billing Address:"),
            _buildBillingOptions(),
            const SizedBox(height: 30),
            const Divider(),
            Text(
              "By proceeding with the payment, I declare that I have read and understood the Privacy Policy as well as accepting the Sales Conditions.",
              style: AppTextstyle.extraLight
                  .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextstyle.semiBold.copyWith(fontSize: 16),
    );
  }

  Widget _buildPaymentMethodOptions() {
    return Column(
      children: List.generate(
        widget.checkoutController.paymentMethods.length,
        (index) {
          final method = widget.checkoutController.paymentMethods[index];
          final isSelected =
              widget.checkoutController.paymentIndex.value == index;
          final isGiftCard = method == "Gift Card";
          final isCreditCard = method == "Credit/Debit Card";

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () async {
                  widget.checkoutController.paymentIndex.value = index;

                  if (!isGiftCard) {
                    giftCardNumberController.clear();
                    securityCodeController.clear();
                  }

                  if (isCreditCard) {
                    final selectedCard =
                        await Get.to(() => PaymentMethodsScreen());
                    if (selectedCard != null) {
                      paymentController.savedCards[paymentController
                          .selectedCardIndex.value] = selectedCard;
                    }
                  }
                },
                child:
                    _buildOption(title: method['name'], isSelected: isSelected),
              ),
              if (isGiftCard && isSelected) _buildGiftCardFields(),
              if (isCreditCard && isSelected) _buildCreditCardView(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGiftCardFields() {
    return Padding(
      padding: const EdgeInsets.only(left: 34, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextField(
            label: "Gift Card Number *",
            controller: giftCardNumberController,
            hintText: "Enter Card Number",
          ),
          const SizedBox(height: 15),
          _buildTextField(
            label: "Security Code *",
            controller: securityCodeController,
            hintText: "Enter Security Code",
          ),
        ],
      ),
    );
  }

  Widget _buildCreditCardView() {
    return Padding(
      padding: const EdgeInsets.only(left: 34, top: 10),
      child: Obx(() {
        final selectedCard = paymentController
            .savedCards[paymentController.selectedCardIndex.value];
        return CommonPaymentCard(
          cardNumber: selectedCard["lastFour"]!,
          expiryDate: selectedCard["expiry"]!,
          cardHolderName: selectedCard["cardHolderName"] ?? "Cardholder",
        );
      }),
    );
  }

  Widget _buildBillingOptions() {
    return Column(
      children: List.generate(
        widget.checkoutController.billingOptions.length,
        (index) => GestureDetector(
          onTap: () {
            widget.checkoutController.addressIndex.value = index;
          },
          child: _buildOption(
            title: widget.checkoutController.billingOptions[index],
            isSelected: widget.checkoutController.addressIndex.value == index,
          ),
        ),
      ),
    );
  }

  Widget _buildOption({required String title, required bool isSelected}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.blackColor
                    : AppColors.blackColor.withOpacity(0.3),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: CircleAvatar(
                backgroundColor:
                    isSelected ? AppColors.blackColor : Colors.transparent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: AppTextstyle.regular.copyWith(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextstyle.semiBold.copyWith(fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}
