import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/category/category_controller.dart';
import 'package:bolver/view/favorite/shimmer/product_grid_shimmer.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CategoryProductScreen extends StatefulWidget {
  final String id;
  const CategoryProductScreen({super.key, required this.id});

  @override
  State<CategoryProductScreen> createState() => _CategoryProductScreenState();
}

class _CategoryProductScreenState extends State<CategoryProductScreen> {
  final categoryController = Get.put(CategoryController());

  @override
  void initState() {
    () async {
      await categoryController.getCategoryProduct(widget.id);
    }();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Column(
          children: [
            // Header Section
            Container(
              height: 60,
              width: Get.width,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blackColor.withOpacity(0.08),
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const Icon(
                        Icons.arrow_back,
                        color: AppColors.blackColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      'category_product',
                      style: AppTextstyle.semiBold.copyWith(fontSize: 20),
                      textDirection: Get.locale?.languageCode == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ],
                ),
              ),
            ),

            // Content Section
            Obx(() {
              if (categoryController.isProduct.value) {
                return const ProductGridShimmer(); // Show shimmer while loading
              }

              if (categoryController.productList.isEmpty) {
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        tr('no_Product'),
                        style: AppTextstyle.regular,
                        textDirection: Get.locale?.languageCode == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                    ],
                  ),
                );
              }

              return Expanded(
                child: GridView.builder(
                  itemCount: categoryController.productList.length,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: Get.height / 1.7,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return ProductView(
                      isFeature: false,
                      isNew: false,
                      isSpecial: false,
                      isFavorite: true,
                      isBlack: false,
                      rating: 0,
                      ratingCount: 0,
                      item: categoryController.productList[index],
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
