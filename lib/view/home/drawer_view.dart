import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/view/account/account_screen.dart';
import 'package:bolver/view/account/my_orders_screen.dart';
import 'package:bolver/view/account/my_wishlist_screen.dart';
import 'package:bolver/view/account/setting/setting_screen.dart';
import 'package:bolver/view/category/category_screen.dart';
import 'package:bolver/view/search/search_detail_screen.dart';
import 'package:bolver/widgets/common_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawerView extends StatelessWidget {
  const DrawerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Container(
        height: Get.height,
        width: Get.width,
        decoration: const BoxDecoration(
          color: AppColors.whiteColor,
        ),
        child: Column(
          children: [
            CommonRow(
              title: 'home',
              image: AppImages.homeWhite,
              onTap: () {
                Get.back();
              },
              bgColor: AppColors.pinkColor,
              isHome: true,
              textColor: AppColors.whiteColor,
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                children: [
                  CommonRow(
                    title: 'categories',
                    image: AppImages.category,
                    onTap: () {
                      Get.to(
                        const CategoryScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                  // CommonRow(
                  //   title: "Offers",
                  //   image: AppImages.offer,
                  //   onTap: () {},
                  // ),
                  CommonRow(
                    title: 'new_arrival',
                    image: AppImages.newArrival,
                    onTap: () {
                      Get.to(
                        const SearchDetailScreen(
                          title: "New Arrival",
                        ),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                  CommonRow(
                    title: 'feature_product',
                    image: AppImages.feature,
                    onTap: () {
                      Get.to(
                        const SearchDetailScreen(
                          title: "Feature Product",
                        ),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                  Container(
                    height: 5,
                    width: Get.width,

                    /// TODO : 21-02-25 my add code remove
                    color: AppColors.lightPinkColor.withOpacity(0.3),
                    // color: AppColors.lightPinkColor.withValues(alpha: 0.3),
                  ),
                  CommonRow(
                    title: 'my_account',
                    image: AppImages.accountBlack,
                    onTap: () {
                      Get.to(
                        const AccountScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                    textColor: AppColors.blackColor,
                  ),
                  CommonRow(
                    title: 'my_wishlist',
                    image: AppImages.favoriteBlack,
                    textColor: AppColors.blackColor,
                    onTap: () {
                      Get.to(
                        const MyWishlistScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                  CommonRow(
                    title: 'my_order',
                    image: AppImages.order,
                    onTap: () {
                      Get.to(
                        const MyOrdersScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                  Container(
                    height: 5,
                    width: Get.width,

                    /// TODO : 21-02-25 my add code remove
                    color: AppColors.lightPinkColor.withOpacity(0.3),
                    // color: AppColors.lightPinkColor.withValues(alpha: 0.3),
                  ),
                  // CommonRow(
                  //   title: "Notifications",
                  //   image: AppImages.notification,
                  //   onTap: () {},
                  // ),
                  // CommonRow(
                  //   title: "Help Center",
                  //   image: AppImages.help,
                  //   onTap: () {},
                  // ),
                  CommonRow(
                    title: 'settings',
                    image: AppImages.setting,
                    onTap: () {
                      Get.to(
                        const SettingScreen(),
                        transition: Transition.fadeIn,
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
