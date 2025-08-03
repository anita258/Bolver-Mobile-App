import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/favorite/favorite_controller.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;
import '../favorite/shimmer/product_grid_shimmer.dart';

class MyWishlistScreen extends StatefulWidget {
  const MyWishlistScreen({super.key});

  @override
  State<MyWishlistScreen> createState() => _MyWishlistScreenState();
}

class _MyWishlistScreenState extends State<MyWishlistScreen> {
  final FavoriteController favoriteController = Get.put(FavoriteController());
  @override
  void initState() {
    favoriteController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: appBar(
          'my_wishlist',
        ),
        body: Column(
          children: [
            Expanded(
              child: Obx(
                () {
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
                        left: 16, right: 00, top: 20, bottom: 20),
                    itemBuilder: (BuildContext context, int index) {
                      return ProductView(
                        isFeature: false,
                        isNew: false,
                        isSpecial: false,
                        isFavorite: true,
                        isBlack: true,
                        isWishlist: true,
                        item: favoriteController.viewWishlistsList[index],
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
                },
              ),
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
            //         isWishlist: true,
            //         item: favoriteController.viewWishlistsList[index],
            //         favoriteOnTap: () async {
            //           print("object1");
            //           // await  favoriteController.addToWishlists();
            //           print("id====>${favoriteController.viewWishlistsList[index]["id"]}");
            //           await  favoriteController.deleteFromWishlists("${favoriteController.viewWishlistsList[index]["id"]}");
            //         },
            //       );
            //     },
            //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //       crossAxisCount: 2,
            //       mainAxisExtent: Get.height / 1.7,
            //     ),
            //   ),
            // ),
          ],
        ));
  }
}
