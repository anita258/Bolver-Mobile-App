import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/favorite/favorite_controller.dart';
import 'package:bolver/view/favorite/shimmer/product_grid_shimmer.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final favoriteController = Get.put(FavoriteController());
  @override
  void initState() {
    // favoriteController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Column(
        children: [
          Container(
            height: 60,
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
            child: Center(
              child: Text(
                'wishlist',
                style: AppTextstyle.semiBold.copyWith(
                  fontSize: 22,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ).tr(),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (favoriteController.isViewWishlists.value) {
                return const ProductGridShimmer(); // Show shimmer while loading
              }

              if (favoriteController.viewWishlistsList.isEmpty) {
                return Center(
                  child: Text(
                    tr('no_wishlist_found'),
                    style: AppTextstyle.regular,
                    textDirection: Get.locale == 'ar'
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                  ),
                );
              }
              return GridView.builder(
                itemCount: favoriteController.viewWishlistsList.length,
                padding: const EdgeInsets.only(
                    left: 16, right: 0, top: 20, bottom: 20),
                itemBuilder: (BuildContext context, int index) {
                  return ProductView(
                    isFeature: false,
                    isNew: false,
                    isSpecial: false,
                    isFavorite: true,
                    isBlack: true,
                    rating: 0,
                    ratingCount: 0,
                    item: favoriteController.viewWishlistsList[index],
                    isWishlist: true,
                    favoriteOnTap: () async {
                      debugPrint("object1");
                      // await  favoriteController.addToWishlists();
                      debugPrint(
                          "id====>${favoriteController.viewWishlistsList[index]["id"]}");
                      await favoriteController.deleteFromWishlists(
                          "${favoriteController.viewWishlistsList[index]["id"]}");
                    },
                  );
                },
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: Get.height / 1.7,
                ),
              );
            }),
          ),
          // Expanded(
          //   child: GridView.builder(
          //     itemCount: favoriteController.viewWishlistsList.length,
          //     padding: const EdgeInsets.only(
          //         left: 16, right: 00, top: 20, bottom: 20),
          //     itemBuilder: (BuildContext context, int index) {
          //       return  ProductView(
          //         isFeature: false,
          //         isNew: false,
          //         isSpecial: false,
          //         isFavorite: true,
          //         isBlack: true,
          //         rating: 0,
          //         ratingCount: 0,
          //         item: favoriteController.viewWishlistsList[index],
          //       );
          //     },
          //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //       crossAxisCount: 2,
          //       mainAxisExtent: Get.height / 1.7,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
