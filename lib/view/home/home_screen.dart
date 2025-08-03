import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/favorite/favorite_controller.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/category/shimmer/banner_shimmer.dart';
import 'package:bolver/view/home/discover_beauty.dart';
import 'package:bolver/view/home/discover_category.dart';
import 'package:bolver/view/home/horizontal_banner.dart';
import 'package:bolver/view/home/notfication_screen.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:bolver/view/home/search_product_screen.dart';
import 'package:bolver/view/home/shimmer/product_shimmer.dart';
import 'package:bolver/view/home/vertical_banner.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_textfield.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

import '../subscription/show_subscription_dialog.dart';

class HomeScreen extends StatefulWidget {
  final HomeController homeController;
  const HomeScreen({super.key, required this.homeController});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final favoriteController = Get.put(FavoriteController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // widget.homeController.customInit();
      if (storage!.read('token') == null) {
        showSubscriptionDialog(context);
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Column(
        children: [
          Container(
            height: 80,
            width: Get.width,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  /// TODO : 21-02-25 my add code remove
                  color: AppColors.blackColor.withOpacity(0.08),
                  // color: AppColors.blackColor.withValues(alpha: 0.08),
                  blurRadius: 2,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonIcon(
                    icon: AppImages.menu,
                    onTap: () {
                      widget.homeController.key.currentState!.openDrawer();
                    },
                  ),

                  // Text(
                  //   'bolver',
                  //   style: AppTextstyle.bold.copyWith(
                  //     fontSize: 18,
                  //   ),
                  //   textDirection: Get.locale == 'ar'
                  //       ? ui.TextDirection.rtl
                  //       : ui.TextDirection.ltr,
                  // ).tr(),
                  Center(
                    child: Image.asset(
                      AppImages.logo,
                      width: Get.width / 4,
                      // height: 100,
                    ),
                  ),
                  CommonIcon(
                    icon: AppImages.notification,
                    onTap: () {
                      Get.to(
                        const NotficationScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),

                  // CommonIcon(
                  //   icon: AppImages.offer,
                  //   onTap: () {
                  //     Get.to(
                  //       const OfferScreen(),
                  //       transition: Transition.fadeIn,
                  //     );
                  //   },
                  // ),
                  // const SizedBox(width: 14),
                  // CommonIcon(
                  //   icon: AppImages.cart,
                  //   onTap: () {},
                  // ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                Padding(
                  padding:
                      const EdgeInsets.only(left: 16, right: 16, bottom: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: CommonTextfield(
                          onTap: () {
                            Get.to(
                              const SearchProductScreen(),
                              transition: Transition.fadeIn,
                            );
                          },
                          title: "",
                          hintText: tr("search_product"),
                          controller: TextEditingController(),

                          /// TODO : 21-02-25 my add code remove
                          borderColor: AppColors.blackColor.withOpacity(0.2),
                          // borderColor: AppColors.blackColor.withValues(alpha: 0.2),
                          isShow: false,
                          prefix: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: CommonIcon(
                              icon: AppImages.search,
                              onTap: () {},
                            ),
                          ),
                        ),
                      ),
                      // const SizedBox(width: 8),
                      // Container(
                      //   height: 50,
                      //   width: 50,
                      //   decoration: BoxDecoration(
                      //     border: Border.all(
                      //       color: AppColors.blackColor.withValues(alpha: 0.2),
                      //     ),
                      //     borderRadius: BorderRadius.circular(8),
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(8),
                      //     child: CommonIcon(
                      //       icon: AppImages.scan,
                      //       onTap: () {},
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                ),
                DiscoverBeauty(
                  homeController: widget.homeController,
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 20),
                    child: Text(
                      'discover_category',
                      style: AppTextstyle.extraLight.copyWith(
                        fontSize: 20,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                DiscoverCategory(homeController: widget.homeController),
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 20),
                  child: Obx(
                    () => widget.homeController.beautyOffer.isEmpty &&
                            widget.homeController.isBanner.value == true
                        ? const BannerShimmer()
                        : widget.homeController.beautyOffer.isNotEmpty
                            ? HorizontalBanner(
                                list: widget.homeController.beautyOffer,
                              )
                            : const SizedBox(),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      'feature_product',
                      style: AppTextstyle.extraLight.copyWith(
                        fontSize: 20,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                Obx(
                  () => widget.homeController.isFeature.value
                      ? const ProductShimmer()
                      : SizedBox(
                          height: Get.height / 2.1,
                          width: Get.width,
                          child: ListView.builder(
                            cacheExtent: 0.999999999,
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            itemCount: widget.homeController.featureList.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, int index) {
                              return widget
                                      .homeController.featureList.isNotEmpty
                                  ? ProductView(
                                      isFeature: true,
                                      isNew: false,
                                      isSpecial: false,
                                      item: widget
                                          .homeController.featureList[index],
                                      favoriteOnTap: () async {
                                        debugPrint("object1");
                                        // await  favoriteController.addToWishlists();
                                        debugPrint(
                                            "id====>${widget.homeController.featureList[index]["id"]}");
                                        await favoriteController.addToWishlists(
                                            "${widget.homeController.featureList[index]["id"]}");
                                      },
                                    )
                                  : const ProductShimmer();
                            },
                          ),
                        ),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10, top: 10),
                    child: Text(
                      'special_offer',
                      style: AppTextstyle.extraLight.copyWith(
                        fontSize: 20,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                Obx(
                  () {
                    debugPrint(
                        "length===>${widget.homeController.weeklySpecialList.length}");
                    return widget.homeController.isWeeklySpecial.value
                        ? const ProductShimmer()
                        : SizedBox(
                            height: Get.height / 1.8,
                            width: Get.width,
                            child: ListView.builder(
                              cacheExtent: 0.999999999,
                              padding:
                                  const EdgeInsets.only(left: 16, right: 16),
                              itemCount: widget
                                  .homeController.weeklySpecialList.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (BuildContext context, int index) {
                                return ProductView(
                                  isFeature: false,
                                  isNew: false,
                                  isSpecial: true,
                                  item: widget
                                      .homeController.weeklySpecialList[index],
                                  rating: widget.homeController
                                                  .weeklySpecialList[index]
                                              ["reviews_avg_rating"] !=
                                          null
                                      ? double.parse(
                                          "${widget.homeController.weeklySpecialList[index]["reviews_avg_rating"]}")
                                      : 0.0,
                                  favoriteOnTap: () async {
                                    debugPrint("object1");
                                    // await  favoriteController.addToWishlists();
                                    debugPrint(
                                        "id====>${widget.homeController.featureList[index]["id"]}");
                                    await favoriteController.addToWishlists(
                                        "${widget.homeController.featureList[index]["id"]}");
                                  },
                                );
                              },
                            ),
                          );
                  },
                ),
                // SizedBox(
                //   height: Get.height / 1.8,
                //   width: Get.width,
                //   child: ListView.builder(
                //     padding: const EdgeInsets.only(left: 16, right: 16),
                //     itemCount: 10,
                //     scrollDirection: Axis.horizontal,
                //     itemBuilder: (BuildContext context, int index) {
                //       return const ProductView(
                //         isFeature: false,
                //         isNew: false,
                //         isSpecial: true,
                //       );
                //     },
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.only(right: 16, left: 16, top: 10),
                  child: Obx(
                    () => widget.homeController.innerBanner.isEmpty &&
                            widget.homeController.isBanner.value == true
                        ? const BannerShimmer()
                        : widget.homeController.innerBanner.isNotEmpty
                            ? VerticalBanner(
                                list: widget.homeController.innerBanner
                                    .first['banner_images'],
                              )
                            : const SizedBox(),
                  ),
                ),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10, top: 15),
                    child: Text(
                      'new_arrivals_text',
                      style: AppTextstyle.extraLight.copyWith(
                        fontSize: 20,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                  ),
                ),
                Obx(
                  () => widget.homeController.isNewArrival.value
                      ? const ProductShimmer()
                      : SizedBox(
                          height: Get.height / 1.8,
                          width: Get.width,
                          child: ListView.builder(
                            cacheExtent: 0.999999999,
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            itemCount: widget.homeController.newArrival.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, int index) {
                              return widget.homeController.newArrival.isNotEmpty
                                  ? ProductView(
                                      isFeature: false,
                                      isNew: true,
                                      isSpecial: false,
                                      item: widget
                                          .homeController.newArrival[index],
                                      favoriteOnTap: () async {
                                        debugPrint("object1");
                                        // await  favoriteController.addToWishlists();
                                        debugPrint(
                                            "id====>${widget.homeController.featureList[index]["id"]}");
                                        await favoriteController.addToWishlists(
                                            "${widget.homeController.featureList[index]["id"]}");
                                      },
                                    )
                                  : const ProductShimmer();
                            },
                          ),
                        ),
                ),
                // Padding(
                //   padding: const EdgeInsets.only(
                //       right: 16, left: 16, top: 20, bottom: 10),
                //   child: CommonBanner(
                //     width: Get.width,
                //     image: AppImages.f1,
                //     height: 218,
                //   ),
                // ),
                // Padding(
                //   padding: const EdgeInsets.only(
                //       right: 16, left: 16, top: 10, bottom: 10),
                //   child: Row(
                //     children: [
                //       Expanded(
                //         child: CommonBanner(
                //           width: Get.width,
                //           image: AppImages.f1,
                //           height: 141,
                //         ),
                //       ),
                //       const SizedBox(width: 14),
                //       Expanded(
                //         child: CommonBanner(
                //           width: Get.width,
                //           image: AppImages.f1,
                //           height: 141,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                // Padding(
                //   padding: const EdgeInsets.only(
                //       right: 16, left: 16, top: 10, bottom: 10),
                //   child: CommonBanner(
                //     width: Get.width,
                //     image: AppImages.f1,
                //     height: 128,
                //   ),
                // ),
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Container(
                        height: Get.height / 1.7,
                        width: Get.width,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              /// TODO : 21-02-25 my add code remove
                              AppColors.lightPinkColor.withOpacity(0.01),
                              AppColors.pinkColor.withOpacity(0.01),
                              AppColors.pinkColor.withOpacity(0.1),
                              AppColors.lightPinkColor.withOpacity(0.1),
                              AppColors.lightPinkColor.withOpacity(0.01),
                              // AppColors.lightPinkColor.withValues(alpha: 0.01),
                              // AppColors.pinkColor.withValues(alpha: 0.01),
                              // AppColors.pinkColor.withValues(alpha: 0.1),
                              // AppColors.lightPinkColor.withValues(alpha: 0.1),
                              // AppColors.lightPinkColor.withValues(alpha: 0.01),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 5, top: 20),
                            child: Text(
                              'your_season',
                              style: AppTextstyle.extraLight.copyWith(
                                fontSize: 20,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                          ),
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              'discover_choose',
                              style: AppTextstyle.extraLight.copyWith(
                                fontSize: 14,
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                              textAlign: TextAlign.center,
                            ).tr(),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 15, bottom: 15, left: 16, right: 16),
                          child: Obx(
                            () => SizedBox(
                              height: 35,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: CommonButton(
                                      title: 'fall',
                                      ontap: () async {
                                        widget.homeController.isSpecial.value =
                                            0;
                                        await widget.homeController
                                            .getSeasonProduct("fall");
                                      },
                                      textSize: 12,
                                      borderColor: Colors.transparent,
                                      bgColor: widget.homeController.isSpecial
                                                  .value ==
                                              0
                                          ? AppColors.orangeColor
                                          : AppColors.whiteColor,
                                      textColor: widget.homeController.isSpecial
                                                  .value ==
                                              0
                                          ? AppColors.whiteColor
                                          : AppColors.blackColor,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CommonButton(
                                      title: 'winter',
                                      textSize: 12,
                                      ontap: () async {
                                        widget.homeController.isSpecial.value =
                                            1;
                                        await widget.homeController
                                            .getSeasonProduct("winter");
                                      },
                                      bgColor: widget.homeController.isSpecial
                                                  .value ==
                                              1
                                          ? AppColors.orangeColor
                                          : AppColors.whiteColor,
                                      borderColor: Colors.transparent,
                                      textColor: widget.homeController.isSpecial
                                                  .value ==
                                              1
                                          ? AppColors.whiteColor
                                          : AppColors.blackColor,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CommonButton(
                                      title: 'spring',
                                      textSize: 12,
                                      ontap: () async {
                                        widget.homeController.isSpecial.value =
                                            2;
                                        await widget.homeController
                                            .getSeasonProduct("spring");
                                      },
                                      bgColor: widget.homeController.isSpecial
                                                  .value ==
                                              2
                                          ? AppColors.orangeColor
                                          : AppColors.whiteColor,
                                      borderColor: Colors.transparent,
                                      textColor: widget.homeController.isSpecial
                                                  .value ==
                                              2
                                          ? AppColors.whiteColor
                                          : AppColors.blackColor,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CommonButton(
                                      title: 'summer',
                                      textSize: 12,
                                      ontap: () async {
                                        widget.homeController.isSpecial.value =
                                            3;
                                        await widget.homeController
                                            .getSeasonProduct("summer");
                                      },
                                      bgColor: widget.homeController.isSpecial
                                                  .value ==
                                              3
                                          ? AppColors.orangeColor
                                          : AppColors.whiteColor,
                                      borderColor: Colors.transparent,
                                      textColor: widget.homeController.isSpecial
                                                  .value ==
                                              3
                                          ? AppColors.whiteColor
                                          : AppColors.blackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: Get.height / 1.8,
                          width: Get.width,
                          child: Obx(
                            () => widget.homeController.seasonList.isNotEmpty
                                ? ListView.builder(
                                    cacheExtent: 0.999999999,
                                    padding: const EdgeInsets.only(
                                        left: 16, right: 16),
                                    itemCount:
                                        widget.homeController.seasonList.length,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return ProductView(
                                        isFeature: false,
                                        isNew: false,
                                        isSpecial: false,
                                        item: widget
                                            .homeController.seasonList[index],
                                      );
                                    },
                                  )
                                : const ProductShimmer(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // const Padding(
                //   padding: EdgeInsets.only(top: 20, bottom: 20),
                //   child: HorizontalBanner(
                //     list: [],
                //   ),
                // ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
