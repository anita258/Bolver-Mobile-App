import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/category/category_controller.dart';
import 'package:bolver/view/category/category_detail_screen.dart';
import 'package:bolver/view/category/shimmer/category_shimmer.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final categoryController = Get.put(CategoryController());
  @override
  void initState() {
    categoryController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: appBar(
        'categories',
      ),
      // body: ListView.builder(
      //   itemCount: categoryController.categoriesList.length,
      //   physics: const BouncingScrollPhysics(),
      //   itemBuilder: (BuildContext context, int index) {
      //     return GestureDetector(
      //       behavior: HitTestBehavior.translucent,
      //       onTap: () {
      //         Get.to(
      //           const CategoryDetailScreen(),
      //           transition: Transition.fadeIn,
      //         );
      //       },
      //       child: Padding(
      //         padding: const EdgeInsets.only(bottom: 16),
      //         child: Container(
      //           height: Get.height / 6,
      //           width: Get.width,
      //           decoration: const BoxDecoration(
      //             image: DecorationImage(
      //               image: AssetImage(
      //                 AppImages.d1,
      //               ),
      //               fit: BoxFit.fill,
      //             ),
      //           ),
      //           child: Padding(
      //             padding:
      //                 const EdgeInsets.only(bottom: 30, left: 16, right: 16),
      //             child: Row(
      //               crossAxisAlignment: CrossAxisAlignment.end,
      //               children: [
      //                 Text(
      //                   "${categoryController.categoriesList[index]["name"]}",
      //                   style: AppTextstyle.regular.copyWith(
      //                     fontSize: 16,
      //                   ),
      //                   textDirection: Get.locale == 'ar'
      //                       ? ui.TextDirection.rtl
      //                       : ui.TextDirection.ltr,
      //                 ),
      //                 const SizedBox(width: 6),
      //                 const Icon(
      //                   Icons.arrow_forward_ios,
      //                   color: AppColors.lightBlackColor,
      //                   size: 20,
      //                 ),
      //               ],
      //             ),
      //           ),
      //         ),
      //       ),
      //     );
      //   },
      // ),
      body: Obx(
        () => categoryController.isCategory.value
            ? const CategoryListShimmerWidget() // Use separate shimmer screen
            : categoryController.categoriesList.isNotEmpty
                ? _buildCategoryList()
                : Center(
                    child: Text(
                      'no_categories_found',
                      style: AppTextstyle.regular,
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
      ),
    );
  }

  Widget _buildCategoryList() {
    return ListView.builder(
      itemCount: categoryController.categoriesList.length,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(top: 20),
      itemBuilder: (BuildContext context, int index) {
        var categoryData = categoryController.categoriesList[index];
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            Get.to(
              CategoryDetailScreen(categoryData: categoryData),
              // const CategoryDetailScreen(),
              transition: Transition.fadeIn,
            );
          },
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.lightGrayColor,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${categoryController.categoriesList[index]["name"]}",
                        style: AppTextstyle.regular.copyWith(fontSize: 16),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.lightBlackColor,
                        size: 15,
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 20, bottom: 20),
                  child: Divider(color: AppColors.darkGrayColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
