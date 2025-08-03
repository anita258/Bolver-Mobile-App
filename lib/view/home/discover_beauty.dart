import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/home/home_controller.dart';
import 'package:bolver/view/home/product_from_banner.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DiscoverBeauty extends StatelessWidget {
  final HomeController homeController;
  const DiscoverBeauty({super.key, required this.homeController});

  @override
  Widget build(BuildContext context) {
    debugPrint("Path======${homeController.banner}");

    // ✅ Preload images before Swiper loads
    // for (var banner in homeController.banner) {
    //   if (banner['photo_full_url']['path'] != null) {
    //     precacheImage(
    //       CachedNetworkImageProvider(banner['photo_full_url']['path']),
    //       context,
    //     );
    //   }
    // }

    return SizedBox(
      height: Get.height / 2,
      width: Get.width,
      child: Obx(() {
        if (homeController.banner.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return Swiper(
          autoplay: true,
          itemCount: homeController.banner.length,
          itemBuilder: (context, index) => _buildBannerItem(context, index),
        );
      }),
    );
  }

  Widget _buildBannerItem(BuildContext context, int index) {
    final bannerData = homeController.banner[index];
    final imageUrl = bannerData['photo_full_url']['path'];
    final title = bannerData['title'];
    final subTitle = bannerData['sub_title'];
    final buttonText = bannerData['button_text'];
    final id = bannerData['id'];

    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        CustomImageWidget(
          isBanner: true,
          fit: BoxFit.fill,
          height: Get.height / 2,
          width: Get.width,
          image: imageUrl,
        ),
        Padding(
          padding: EdgeInsets.only(
              left: 16, right: Get.width / 7, bottom: 16, top: 16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.whiteColor.withOpacity(0.4),
                  AppColors.whiteColor.withOpacity(0.7),
                  AppColors.whiteColor.withOpacity(0.5),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subTitle,
                      style: AppTextstyle.bold.copyWith(fontSize: 14)),
                  const SizedBox(height: 5),
                  Text(title,
                      style: AppTextstyle.regular.copyWith(fontSize: 12)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 30,
                    width: MediaQuery.of(context).size.width / 2.5,
                    child: CommonButton(
                      title: buttonText,
                      ontap: () {
                        Get.to(
                          BannerProductScreen(id: id),
                          transition: Transition.fadeIn,
                        );
                      },
                      textSize: 12,
                      radius: 4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
