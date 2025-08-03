import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/controller/personalDetails/shimmer/product_shimmer.dart';
import 'package:bolver/controller/product/product_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/home/product_detail/all_product_screen.dart';
import 'package:bolver/view/home/product_detail/description_screen.dart';
import 'package:bolver/view/home/product_detail/review_screen.dart';
import 'package:bolver/view/home/product_view.dart';
import 'package:bolver/view/home/product_detail/try_on_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_card.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:bolver/widgets/detail_row.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends StatefulWidget {
  final String slug;

  const ProductDetailScreen({super.key, required this.slug});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final ProductController productController;
  final cartController = Get.put(CartController());

  @override
  void initState() {
    super.initState();
    Get.delete<ProductController>();
    productController = Get.put(ProductController());
    Future.delayed(Duration.zero, () {
      productController.customInit(widget.slug);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          shadowColor: AppColors.whiteColor,
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back,
              color: AppColors.blackColor,
              size: 24,
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(
                  right: storage!.read('token') != null ? 0 : 14),
              child: CommonIcon(
                icon: AppImages.share,
                onTap: () {},
              ),
            ),
            storage!.read('token') != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 14, right: 14),
                    child: CommonIcon(
                      icon: AppImages.favoriteBlack,
                      onTap: () {},
                    ),
                  )
                : const SizedBox(),
            // Padding(
            //   padding: const EdgeInsets.only(right: 16),
            //   child: CommonIcon(
            //     icon: AppImages.blackCart,
            //     onTap: () async {

            //     },
            //   ),
            // )
          ],
        ),
        body: Obx(() {
          if (productController.isLoading.value) {
            return ProductScreenShimmer();
          }

          final product = productController.productDetails;
          final List<dynamic> imageList = product['images_full_url'] ?? [];

          return ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              SizedBox(
                height: Get.height / 2,
                child: Swiper(
                  autoplay: false,
                  itemBuilder: (BuildContext context, int index) {
                    final imageUrl = (imageList.isNotEmpty &&
                            imageList[index]['path'] != null)
                        ? imageList[index]['path']
                        : null;

                    return GestureDetector(
                      onTap: () {
                        Get.to(
                          const TryOnScreen(),
                          transition: Transition.fadeIn,
                        );
                      },
                      child: CustomImageWidget(
                        image: imageUrl ?? AppImages.i1,
                        width: Get.width / 2,
                      ),
                    );
                  },
                  itemCount: imageList.isNotEmpty ? imageList.length : 1,
                  //  pagination: const SwiperPagination(),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 16, right: 16, bottom: 3, top: 10),
                      child: Text(
                        product['name'] ?? "Product Name",
                        style: AppTextstyle.semiBold.copyWith(fontSize: 16),
                        softWrap: true,
                        maxLines: null,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16, right: 16, bottom: 3, top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        RatingBar(
                          filledColor: AppColors.blackColor,
                          isHalfAllowed: true,
                          halfFilledIcon: Icons.star_half,
                          halfFilledColor: AppColors.blackColor,
                          filledIcon: Icons.star,
                          emptyIcon: Icons.star_border,
                          onRatingChanged: (value) => debugPrint('$value'),
                          initialRating: productController.averageRating.value,
                          maxRating: 5,
                          size: 15,
                        ),
                        Text(
                          " (${productController.totalReviews.value})",
                          style: AppTextstyle.extraLight.copyWith(
                            fontSize: 12,
                            color: AppColors.lightBlackColor,
                          ),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 3),
                child: Text(
                  product['meta_description'] ?? "",
                  style: AppTextstyle.extraLight.copyWith(
                    fontSize: 16,
                    color: AppColors.lightBlackColor.withOpacity(0.5),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 20, bottom: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          if (productController.discountPrice.value > 0) ...[
                            Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(right: 3),
                                  child: CommonCurrency(),
                                ),
                                Text(
                                  productController.originalPrice.value
                                      .toStringAsFixed(2),
                                  style: AppTextstyle.extraLight.copyWith(
                                    fontSize: 14,
                                    decoration: TextDecoration.lineThrough,
                                    color: AppColors.lightBlackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                          ],
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(right: 3),
                                child: CommonCurrency(),
                              ),
                              Text(
                                productController.finalPrice.value
                                    .toStringAsFixed(2),
                                style: AppTextstyle.semiBold.copyWith(
                                  fontSize: 24,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20, left: 10),
                      child: Container(
                        height: 50,
                        width: 2,
                        decoration: BoxDecoration(
                          /// TODO : 21-02-25 my add code remove
                          color: AppColors.lightBlackColor.withOpacity(0.1),
                          // color: AppColors.lightBlackColor.withValues(alpha: 0.1),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Obx(() {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor:
                                      productController.isInStock.value
                                          ? AppColors.greenColor
                                          : AppColors.redColor,
                                  radius: 3,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  productController.isInStock.value
                                      ? "in_stock"
                                      : "out_of_stock",
                                  style: AppTextstyle.extraLight.copyWith(
                                    fontSize: 14,
                                    color: AppColors.lightBlackColor,
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ).tr(),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Text(
                                  "( ${productController.stockQuantity.value} )",
                                  style: AppTextstyle.extraLight.copyWith(
                                    fontSize: 16,

                                    /// TODO : 21-02-25 my add code remove
                                    color: AppColors.lightBlackColor
                                        .withOpacity(0.5),
                                    // color: AppColors.lightBlackColor.withValues(alpha: 0.5),
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "items",
                                  style: AppTextstyle.extraLight.copyWith(
                                    fontSize: 16,

                                    /// TODO : 21-02-25 my add code remove
                                    color: AppColors.lightBlackColor
                                        .withOpacity(0.5),
                                    // color: AppColors.lightBlackColor.withValues(alpha: 0.5),
                                  ),
                                  textDirection: Get.locale == 'ar'
                                      ? ui.TextDirection.rtl
                                      : ui.TextDirection.ltr,
                                ).tr(),
                              ],
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
              productController.isAddedToBag.value &&
                      storage!.read('token') != null
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (productController.quantity.value > 0) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.blackColor, width: 1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.remove, size: 10),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                        minWidth: 24, minHeight: 24),
                                    onPressed: () async {
                                      productController.decreaseQuantity();
                                      if (productController.quantity.value ==
                                          0) {
                                        productController.isAddedToBag.value =
                                            false;
                                      }
                                      await cartController.addToCart(
                                          "${productController.productDetails['id']}",
                                          productController.quantity.value
                                              .toString());
                                    },
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                SizedBox(
                                  height: 34,
                                  width: 65,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Center(
                                      child: Text(
                                          "${productController.quantity.value}"),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.blackColor, width: 1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.add, size: 10),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                        minWidth: 24, minHeight: 24),
                                    onPressed: () async {
                                      productController.increaseQuantity();
                                      if (productController.quantity.value ==
                                          0) {
                                        productController.isAddedToBag.value =
                                            false;
                                      }
                                      await cartController.addToCart(
                                          "${productController.productDetails['id']}",
                                          productController.quantity.value
                                              .toString());
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 24),
                              child: SizedBox(
                                width: 353,
                                height: 56,
                                child: CommonButton(
                                  title: "add_to_bag",
                                  ontap: () async {
                                    await cartController.addToCart(
                                        "${productController.productDetails['id']}",
                                        "1");
                                    productController.addToBag();
                                  },
                                  isRight: true,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : storage!.read('token') != null
                      ? Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 24),
                          child: SizedBox(
                            width: 353,
                            height: 56,
                            child: CommonButton(
                              title: "add_to_bag",
                              ontap: () async {
                                await cartController.addToCart(
                                    "${productController.productDetails['id']}",
                                    "1");
                                productController.addToBag();
                              },
                              isRight: true,
                            ),
                          ),
                        )
                      : const SizedBox(),

              // Padding(
              //   padding: const EdgeInsets.only(left: 16, right: 16),
              //   child: Text(
              //     "shades",
              //     style: AppTextstyle.semiBold.copyWith(
              //       fontSize: 16,
              //     ),
              //     textDirection: Get.locale == 'ar'
              //         ? ui.TextDirection.rtl
              //         : ui.TextDirection.ltr,
              //   ).tr(),
              // ),
              // Padding(
              //   padding: const EdgeInsets.only(bottom: 20, top: 10),
              //   child: SizedBox(
              //     height: 55,
              //     width: Get.width,
              //     child: ListView.builder(
              //       itemCount: 10,
              //       scrollDirection: Axis.horizontal,
              //       padding: const EdgeInsets.only(left: 16, right: 16),
              //       itemBuilder: (BuildContext context, int index) {
              //         return Obx(
              //           () => GestureDetector(
              //             behavior: HitTestBehavior.translucent,
              //             onTap: () {
              //               productController.colorIndex.value = index;
              //             },
              //             child: ColorCircle(
              //               borderColor:
              //                   productController.colorIndex.value == index
              //                       ? AppColors.orangeColor
              //                       : Colors.transparent,
              //             ),
              //           ),
              //         );
              //       },
              //     ),
              //   ),
              // ),
              const Padding(
                padding: EdgeInsets.only(left: 16, right: 16, bottom: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: CommonCard(
                        image: AppImages.flask,
                        title: "100 ml / 0.220 FL.OZ",
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: CommonCard(
                        image: AppImages.delivery,
                        title: 'quick_delivery',
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 16, right: 16, bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: CommonCard(
                        image: AppImages.product,
                        title: "20_months",
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CommonCard(
                        image: AppImages.factory,
                        title: 'shipping_charge',
                      ),
                    ),
                  ],
                ),
              ),
              DetailRow(
                title: "description",
                ontap: () {
                  Get.to(
                    DescriptionScreen(
                      descType: 0,
                      description:
                          productController.productDetails['details'] ??
                              'No description available',
                    ),
                    transition: Transition.fadeIn,
                  );
                },
              ),
              // DetailRow(
              //   title: "ingredients",
              //   ontap: () {
              //     Get.to(
              //       const DescriptionScreen(descType: 1),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              // DetailRow(
              //   title: "advices",
              //   ontap: () {
              //     Get.to(
              //       const DescriptionScreen(descType: 2),
              //       transition: Transition.fadeIn,
              //     );
              //   },
              // ),
              DetailRow(
                title: "reviews",
                ontap: () {
                  debugPrint("Product Details: $product");
                  debugPrint("Passing Product ID: ${product['id']}");

                  Get.to(
                    ReviewScreen(),
                    arguments: {
                      'product_id': product['id'],
                    },
                    transition: Transition.rightToLeft,
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 20, bottom: 10, left: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "similar_product",
                      style: AppTextstyle.bold.copyWith(fontSize: 14),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                    InkWell(
                      onTap: () {
                        Get.to(
                          AllProductScreen(
                            products: productController.remainingProducts,
                          ),
                          transition: Transition.fadeIn,
                        );
                      },
                      child: Text(
                        "view_all",
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 12,
                          color: AppColors.pinkColor,
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                          decorationColor: AppColors.pinkColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr(),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Get.height / 1.8,
                width: Get.width,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Obx(() {
                    if (productController.firstTwoProducts.isEmpty) {
                      return Center(
                        child: Text(
                          "No similar products found",
                          style: AppTextstyle.regular.copyWith(fontSize: 14),
                        ),
                      );
                    }
                    return Row(
                      children:
                          productController.firstTwoProducts.map((product) {
                        return Expanded(
                          child: ProductView(
                            isFeature: false,
                            isNew: false,
                            isSpecial: true,
                            item: product,
                          ),
                        );
                      }).toList(),
                    );
                  }),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                    top: 20, bottom: 10, left: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "people_like",
                      style: AppTextstyle.bold.copyWith(
                        fontSize: 14,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ).tr(),
                    InkWell(
                      onTap: () {
                        Get.to(
                          const AllProductScreen(
                            products: [],
                          ),
                          transition: Transition.fadeIn,
                        );
                      },
                      child: Text(
                        "view_all",
                        style: AppTextstyle.regular.copyWith(
                          fontSize: 12,
                          color: AppColors.pinkColor,
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                          decorationColor: AppColors.pinkColor,
                        ),
                        textDirection: Get.locale == 'ar'
                            ? ui.TextDirection.rtl
                            : ui.TextDirection.ltr,
                      ).tr(),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Get.height / 1.8,
                width: Get.width,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Obx(() {
                    if (productController.firstTwoProducts.isEmpty) {
                      return Center(
                        child: Text(
                          "No products found",
                          style: AppTextstyle.regular.copyWith(fontSize: 14),
                        ),
                      );
                    }
                    return Row(
                      children:
                          productController.firstTwoProducts.map((product) {
                        return Expanded(
                          child: ProductView(
                            isFeature: false,
                            isNew: false,
                            isSpecial: true,
                            item: product,
                          ),
                        );
                      }).toList(),
                    );
                  }),
                ),
              ),
            ],
          );
        }));
  }
}
