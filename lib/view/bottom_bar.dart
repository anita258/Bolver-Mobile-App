// ignore_for_file: unrelated_type_equality_checks

import 'dart:io';

import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/controller/favorite/favorite_controller.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/view/account/account_screen.dart';
import 'package:bolver/view/cart/cart_screen.dart';
import 'package:bolver/view/favorite/favorite_screen.dart';
import 'package:bolver/view/home/drawer_view.dart';
import 'package:bolver/view/home/home_screen.dart';
import 'package:bolver/view/search/search_screen.dart';
import 'package:bolver/widgets/common_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  final homeController = Get.put(HomeController());
  final cartcontroller = Get.put(CartController());
  final favoriteController = Get.put(FavoriteController());
  @override
  void initState() {
    cartcontroller.customInit();
    favoriteController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerView(),
      key: homeController.key,
      backgroundColor: AppColors.whiteColor,
      bottomNavigationBar: Container(
        height: Platform.isIOS ? 100 : 70,
        width: Get.width,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          boxShadow: [
            BoxShadow(
              /// TODO : 21-02-25 my add code remove
              color: AppColors.blackColor.withOpacity(0.08),
              // color: AppColors.blackColor.withValues(alpha: 0.08),
              blurRadius: 2,
              offset: const Offset(0.4, 0.2),
            )
          ],
        ),
        child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Obx(
              () => Get.locale == 'ar'
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonMenu(
                          icon: AppImages.profile,
                          title: 'account',
                          color: homeController.index.value == 4
                              ? AppColors.pinkColor

                              /// TODO : 24-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 4;
                          },
                        ),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            CommonMenu(
                              icon: AppImages.favorite,
                              title: 'wishlist',
                              color: homeController.index.value == 3
                                  ? AppColors.pinkColor

                                  /// TODO : 21-02-25 my add code remove
                                  : AppColors.lightBlackColor.withOpacity(0.5),
                              // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                              onTap: () {
                                homeController.index.value = 3;
                              },
                            ),
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.redColor,
                              child: Text(
                                "${cartcontroller.cartItems.length}",
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 12,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            CommonMenu(
                              icon: AppImages.cart,
                              title: 'my_bag',
                              color: homeController.index.value == 2
                                  ? AppColors.pinkColor

                                  /// TODO : 21-02-25 my add code remove
                                  : AppColors.lightBlackColor.withOpacity(0.5),
                              // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                              onTap: () {
                                homeController.index.value = 2;
                              },
                            ),
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.redColor,
                              child: Text(
                                "${favoriteController.viewWishlistsList.length}",
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 12,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        CommonMenu(
                          icon: AppImages.search,
                          title: 'search',
                          color: homeController.index.value == 1
                              ? AppColors.pinkColor

                              /// TODO : 21-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 1;
                          },
                        ),
                        CommonMenu(
                          icon: AppImages.home,
                          title: 'home',
                          color: homeController.index.value == 0
                              ? AppColors.pinkColor

                              /// TODO : 21-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 0;
                          },
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonMenu(
                          icon: AppImages.home,
                          title: 'home',
                          color: homeController.index.value == 0
                              ? AppColors.pinkColor

                              /// TODO : 21-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 0;
                          },
                        ),
                        CommonMenu(
                          icon: AppImages.search,
                          title: 'search',
                          color: homeController.index.value == 1
                              ? AppColors.pinkColor

                              /// TODO : 21-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 1;
                          },
                        ),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            CommonMenu(
                              icon: AppImages.cart,
                              title: 'my_bag',
                              color: homeController.index.value == 2
                                  ? AppColors.pinkColor

                                  /// TODO : 21-02-25 my add code remove
                                  : AppColors.lightBlackColor.withOpacity(0.5),
                              // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                              onTap: () {
                                homeController.index.value = 2;
                              },
                            ),
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.redColor,
                              child: Obx(
                                () => Text(
                                  cartcontroller.cartItems.isNotEmpty
                                      ? "${cartcontroller.cartItems.fold<int>(0, (pre, e) => pre + (e['quantity'] as int))}"
                                      : "0",
                                  style: AppTextstyle.semiBold.copyWith(
                                    fontSize: 12,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            CommonMenu(
                              icon: AppImages.favorite,
                              title: 'wishlist',
                              color: homeController.index.value == 3
                                  ? AppColors.pinkColor

                                  /// TODO : 21-02-25 my add code remove
                                  : AppColors.lightBlackColor.withOpacity(0.5),
                              // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                              onTap: () {
                                homeController.index.value = 3;
                              },
                            ),
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.redColor,
                              child: Text(
                                "${favoriteController.viewWishlistsList.length}",
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 12,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        CommonMenu(
                          icon: AppImages.profile,
                          title: 'account',
                          color: homeController.index.value == 4
                              ? AppColors.pinkColor

                              /// TODO : 21-02-25 my add code remove
                              : AppColors.lightBlackColor.withOpacity(0.5),
                          // : AppColors.lightBlackColor.withValues(alpha: 0.5),
                          onTap: () {
                            homeController.index.value = 4;
                          },
                        )
                      ],
                    ),
            )),
      ),
      body: Obx(
        () => homeController.index.value == 0
            ? HomeScreen(
                homeController: homeController,
              )
            : homeController.index.value == 1
                ? const SearchScreen()
                : homeController.index.value == 2
                    ? CartScreen(
                        cartController: cartcontroller,
                      )
                    : homeController.index.value == 3
                        ? const FavoriteScreen()
                        : const AccountScreen(),
      ),
    );
  }
}
