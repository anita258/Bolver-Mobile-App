import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CartItemView extends StatelessWidget {
  final String name;
  final double price;
  final int quantity;
  final String image;

  const CartItemView({
    super.key,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImageWidget(
              image: image.isNotEmpty ? image : AppImages.i1,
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
                      name,
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 16,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '3.5 gm',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 10,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    const SizedBox(width: 6),
                    Row(children: [
                      Text(
                        'Shade:',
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
                    ]),
                    const SizedBox(width: 6),
                    Text(
                      '$quantity pcs',
                      style: AppTextstyle.regular.copyWith(
                        fontSize: 10,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(right: 3),
                          child: CommonCurrency(),
                        ),
                        Text(
                          price.toStringAsFixed(2),
                          style: AppTextstyle.semiBold.copyWith(fontSize: 18),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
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
    );
  }
}
