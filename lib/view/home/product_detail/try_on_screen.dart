import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/product/product_controller.dart';
import 'package:bolver/widgets/color_circle.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_try_on.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class TryOnScreen extends StatefulWidget {
  const TryOnScreen({super.key});

  @override
  TryOnScreenState createState() => TryOnScreenState();
}

class TryOnScreenState extends State<TryOnScreen> {
  final productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Obx(
              () => productController.showSplitView.value
                  ? Stack(
                      children: [
                        Image.asset(
                          AppImages.after,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width / 2,
                              child: Image.asset(
                                AppImages.before,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: MediaQuery.of(context).size.width / 2 - 2,
                          bottom: 0,
                          child: Container(
                            width: 2,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    )
                  : Stack(
                      children: [
                        Image.asset(
                          AppImages.tryon,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                        Obx(
                          () => Positioned(
                            top: 480,
                            left: 0,
                            child: AnimatedOpacity(
                              opacity:
                                  productController.showBrightnessOverlay.value
                                      ? productController.overlayOpacity.value
                                      : 0.0,
                              duration: const Duration(milliseconds: 300),
                              child: Container(
                                width: 420,
                                height: 120,

                                /// TODO : 21-02-25 my add code remove
                                color: Colors.black.withOpacity(0.4),
                                // color: Colors.black.withValues(alpha: 0.4),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: 300,
                                      child: Slider(
                                        min: 0,
                                        max: 2,
                                        divisions: 2,
                                        value: productController
                                            .brightnessValue.value,
                                        onChanged: (value) {
                                          productController
                                              .brightnessValue.value = value;
                                        },
                                        activeColor: Colors.white,

                                        /// TODO : 21-02-25 my add code remove
                                        inactiveColor:
                                            Colors.white.withOpacity(0.6),
                                        // inactiveColor: Colors.white.withValues(alpha: 0.6),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 300,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  productController
                                                      .brightnessValue
                                                      .value = 0;
                                                },
                                                icon: const Icon(Icons.circle,
                                                    color: Colors.white),
                                                iconSize: 14,
                                              ),
                                              Text(
                                                'Dark',
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12),
                                                textDirection: Get.locale ==
                                                        const Locale('ar')
                                                    ? ui.TextDirection.rtl
                                                    : ui.TextDirection.ltr,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  productController
                                                      .brightnessValue
                                                      .value = 1;
                                                },
                                                icon: Icon(
                                                  Icons.circle,

                                                  /// TODO : 21-02-25 my add code remove
                                                  color: Colors.white
                                                      .withOpacity(0.5),
                                                  // color: Colors.white.withValues(alpha: 0.5),
                                                ),
                                                iconSize: 14,
                                              ),
                                              Text(
                                                'Original',
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12),
                                                textDirection: Get.locale ==
                                                        const Locale('ar')
                                                    ? ui.TextDirection.rtl
                                                    : ui.TextDirection.ltr,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  productController
                                                      .brightnessValue
                                                      .value = 2;
                                                },
                                                icon: const Icon(
                                                    Icons.circle_outlined,
                                                    color: Colors.white),
                                                iconSize: 14,
                                              ),
                                              Text(
                                                'Bright',
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12),
                                                textDirection: Get.locale ==
                                                        const Locale('ar')
                                                    ? ui.TextDirection.rtl
                                                    : ui.TextDirection
                                                        .ltr, // Reduce text size
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          Positioned(
            top: 79,
            right: 20,
            child: InkWell(
              onTap: () => Get.back(),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  /// TODO : 21-02-25 my add code remove
                  color: Colors.white.withOpacity(0.6),
                  // color: Colors.white.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.black, size: 18),
              ),
            ),
          ),
          Positioned(
            top: 260,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonTryOn(imagePath: AppImages.camera, onTap: () {}),
                const SizedBox(height: 16),
                CommonTryOn(imagePath: AppImages.image, onTap: () {}),
                const SizedBox(height: 16),
                CommonTryOn(imagePath: AppImages.share, onTap: () {}),
                const SizedBox(height: 16),
                CommonTryOn(
                  imagePath: AppImages.afterEffect,
                  onTap: () {
                    productController.showSplitView.value =
                        !productController.showSplitView.value;
                  },
                ),
                const SizedBox(height: 16),
                CommonTryOn(
                  imagePath: AppImages.brightness,
                  onTap: () {
                    productController.showBrightnessOverlay.value =
                        !productController.showBrightnessOverlay.value;
                    productController.overlayOpacity.value =
                        productController.showBrightnessOverlay.value
                            ? 0.8
                            : 0.0;
                  },
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: SizedBox(
                      height: 54,
                      width: Get.width,
                      child: ListView.builder(
                        itemCount: 10,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index) {
                          return Obx(
                            () => GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {
                                productController.colorIndex.value = index;
                              },
                              child: ColorCircle(
                                borderColor:
                                    productController.colorIndex.value == index
                                        ? AppColors.orangeColor
                                        : Colors.transparent,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Matte Lipstick Shade 12",
                            style: AppTextstyle.semiBold.copyWith(
                              fontSize: 15,
                            ),
                            textDirection: Get.locale == 'ar'
                                ? ui.TextDirection.rtl
                                : ui.TextDirection.ltr,
                          ),
                          Text(
                            "Clinger 3.5 g",
                            style: AppTextstyle.extraLight.copyWith(
                              fontSize: 14,
                            ),
                            textDirection: Get.locale == 'ar'
                                ? ui.TextDirection.rtl
                                : ui.TextDirection.ltr,
                          ),
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(right: 3),
                                child: CommonCurrency(),
                              ),
                              Text(
                                "12.00",
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 20,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                            ],
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          "Add To Bag",
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
