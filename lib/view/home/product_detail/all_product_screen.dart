import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class AllProductScreen extends StatefulWidget {
  final List<dynamic> products;

  const AllProductScreen({super.key, required this.products});

  @override
  State<AllProductScreen> createState() => _AllProductScreenState();
}

class _AllProductScreenState extends State<AllProductScreen> {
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
                      'view_all',
                      style: AppTextstyle.semiBold.copyWith(fontSize: 20),
                      textDirection: Get.locale?.languageCode == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ],
                ),
              ),
            ),

            Expanded(
              child: widget.products.isEmpty
                  ? Center(
                      child: Text(
                        "No products available",
                        style: AppTextstyle.regular.copyWith(fontSize: 14),
                      ),
                    )
                  : GridView.builder(
                      itemCount: widget.products.length,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 20),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: Get.height / 1.7,
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        return ProductView(
                          isFeature: false,
                          isNew: false,
                          isSpecial: true,
                          item: widget.products[index],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
