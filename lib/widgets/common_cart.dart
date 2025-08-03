import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/auth/signin_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CartItem extends StatefulWidget {
  final String name;
  final double price;
  final int quantity;
  final String image;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const CartItem({
    super.key,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  String? selectedShade;

  @override
  Widget build(BuildContext context) {
    return storage!.read('token') != null
        ? Stack(
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // GestureDetector(
                      //   onTap: () {},
                      //   child: Image.asset(
                      //     AppImages.favorite,
                      //     width: 20,
                      //     height: 20,
                      //   ),
                      // ),
                      // const SizedBox(width: 8),
                      GestureDetector(
                        onTap: widget.onRemove,
                        child: Image.asset(
                          AppImages.bin2,
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomImageWidget(
                        image: widget.image.isNotEmpty
                            ? widget.image
                            : AppImages.i1,
                        width: 124,
                        height: 124,
                        fit: BoxFit.cover,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 14.0, left: 16, bottom: 32, top: 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.name,
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 16,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    '3.5 gm',
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 10,
                                    ),
                                    textDirection: Get.locale == 'ar'
                                        ? ui.TextDirection.rtl
                                        : ui.TextDirection.ltr,
                                  ),
                                  const Spacer(),
                                  Text(
                                    tr('shade_text'),
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 10,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'Nude',
                                    style: AppTextstyle.regular.copyWith(
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.only(right: 3),
                                        child: CommonCurrency(),
                                      ),
                                      Text(
                                        '${widget.price}',
                                        style: AppTextstyle.semiBold
                                            .copyWith(fontSize: 18),
                                        textDirection: Get.locale == 'ar'
                                            ? ui.TextDirection.rtl
                                            : ui.TextDirection.ltr,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        onTap: widget.onDecrement,
                                        child: const Icon(
                                          Icons.remove_circle_outline,
                                          size: 18,
                                          color: AppColors.grayColor,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${widget.quantity} pcs',
                                        style: AppTextstyle.regular.copyWith(
                                          fontSize: 12,
                                        ),
                                        textDirection: Get.locale == 'ar'
                                            ? ui.TextDirection.rtl
                                            : ui.TextDirection.ltr,
                                      ),
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: widget.onIncrement,
                                        child: const Icon(
                                          Icons.add_circle_outline,
                                          size: 18,
                                          color: AppColors.grayColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
          );
  }
}
