import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/view/category/category_product_screen.dart';
import 'package:bolver/view/home/shimmer/category_shimmer.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class DiscoverCategory extends StatelessWidget {
  final HomeController homeController;
  const DiscoverCategory({super.key, required this.homeController});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      width: Get.width,
      child: Obx(
        () => homeController.isLoading.value
            ? const CategoryShimmerWidget()
            : homeController.category.isNotEmpty
                ? ListView.builder(
                    itemCount: homeController.category.length,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () {
                          debugPrint(
                              "Category???????${homeController.category[index]['id']}");
                          Get.to(
                            CategoryProductScreen(
                              id: "${homeController.category[index]['id']}",
                            ),
                            transition: Transition.rightToLeft,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Column(
                            children: [
                              Container(
                                height: 68,
                                width: 68,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child:
                                      //  Image.asset(
                                      //   AppImages.bg,
                                      //   fit: BoxFit.fill,
                                      // ),
                                      CustomImageWidget(
                                    image:
                                        "${homeController.category[index]['icon_full_url']['path']}",
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "${homeController.category[index]['name']}",
                                style: AppTextstyle.regular.copyWith(
                                  fontSize: 14,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : const SizedBox(),
      ),
    );
  }
}
