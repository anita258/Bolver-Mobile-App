import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/controller/cart/cart_controller.dart';
import 'package:bolver/controller/product/product_controller.dart';
import 'package:bolver/main.dart';
import 'package:bolver/view/home/product_detail/product_detail_screen.dart';
import 'package:bolver/widgets/common_button.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:bolver/widgets/common_quantity_selection.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'dart:ui' as ui;

import 'package:get/get.dart';

class ProductView extends StatefulWidget {
  final bool isFeature;
  final bool isNew;
  final bool isSpecial;
  final bool? isFavorite;
  final bool? isBlack;
  dynamic item;
  final double? rating;
  final int? ratingCount;
  final bool isWishlist;
  final void Function()? favoriteOnTap;
  ProductView({
    super.key,
    required this.isFeature,
    required this.isNew,
    required this.isSpecial,
    this.isFavorite = false,
    this.isBlack = false,
    this.item,
    this.rating,
    this.ratingCount,
    this.favoriteOnTap,
    this.isWishlist = false,
  });

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  final producDetailsController = Get.put(ProductController());
  final cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    int itemId = widget.item['id'];

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.to(
          () => ProductDetailScreen(slug: widget.item?['slug'] ?? ''),
          transition: Transition.fadeIn,
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 14, top: 10, bottom: 10),
        child: Container(
          width: Get.width / 1.7,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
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
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                widget.isNew == true || widget.isSpecial == true
                    ? Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: AppColors.lightBlueColor,
                              border: Border.all(
                                /// TODO : 21-02-25 my add code remove
                                color: AppColors.blackColor.withOpacity(0.05),
                                // color: AppColors.blackColor.withValues(alpha: 0.05),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                widget.isNew ? "new" : "special_offer_text",
                                style: AppTextstyle.regular.copyWith(
                                  fontSize: 10,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                              ).tr(),
                            ),
                          ),
                          const Spacer(),
                          storage!.read('token') != null
                              ? CommonIcon(
                                  icon: widget.item['is_wishlisted'] == true
                                      ? AppImages.saveFavorite
                                      : AppImages.favorite,
                                  iconColor:
                                      widget.item['is_wishlisted'] == true
                                          ? AppColors.pinkColor
                                          : AppColors.lightBlackColor,
                                  onTap: () {
                                    if (widget.favoriteOnTap != null) {
                                      setState(() {
                                        widget.item['is_wishlisted'] =
                                            !widget.item['is_wishlisted'];
                                      });
                                      widget.favoriteOnTap!();
                                    }
                                  },
                                )
                              : const SizedBox(),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          storage!.read('token') != null
                              ? CommonIcon(
                                  /*icon: widget.isWishlist
                                      ? AppImages.saveFavorite
                                      : AppImages.favorite,
                                  iconColor: widget.isWishlist
                                      ? AppColors.pinkColor
                                      : AppColors.lightBlackColor,*/
                                  ///todo : K.This code has been added because API is not available. If API is available later, it will have to be removed.
                                  icon: widget.isWishlist == false
                                      ? AppImages.favorite
                                      : (widget.isWishlist ||
                                              widget.item['is_wishlisted'] ==
                                                  true)
                                          ? AppImages.saveFavorite
                                          : AppImages.favorite,

                                  ///todo : K.This code has been added because API is not available. If API is available later, it will have to be removed.
                                  iconColor: widget.isWishlist == false
                                      ? AppColors.lightBlackColor
                                      : (widget.isWishlist ||
                                              widget.item['is_wishlisted'] ==
                                                  true)
                                          ? AppColors.pinkColor
                                          : AppColors.lightBlackColor,
                                  onTap: widget.favoriteOnTap ?? () {},
                                )
                              : const SizedBox(),
                          widget.isFeature && storage!.read('token') != null
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Container(
                                    height: 30,
                                    width: 31,
                                    decoration: BoxDecoration(
                                      color: AppColors.blackColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(6.0),
                                      child: CommonIcon(
                                        icon: AppImages.whitecart,
                                        onTap: () async {
                                          await cartController.addToCart(
                                              "${widget.item['id']}", "1");
                                        },
                                        iconColor: AppColors.whiteColor,
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                        ],
                      ),
                const SizedBox(height: 10),
                Expanded(
                  child: widget.item != null
                      ? CustomImageWidget(
                          image:
                              "${widget.item['thumbnail_full_url']['path'] ?? ""}",
                        )
                      : Container(
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                AppImages.i1,
                              ),
                            ),
                          ),
                        ),
                ),
                widget.isFeature
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'try_on_now',
                              style: AppTextstyle.extraLight.copyWith(
                                fontSize: 14,

                                /// TODO : 21-02-25 my add code remove
                                color: AppColors.blackColor.withOpacity(0.4),
                                // color: AppColors.blackColor.withValues(alpha: 0.4),
                              ),
                              textDirection: Get.locale == 'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                            ).tr(),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.arrow_forward,
                              size: 24,

                              /// TODO : 21-02-25 my add code remove
                              color: AppColors.blackColor.withOpacity(0.2),
                              // color: AppColors.blackColor.withValues(alpha: 0.2),
                            )
                          ],
                        ),
                      )
                    : const SizedBox(),
                !widget.isFeature
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          widget.item != null
                              ? widget.item['name'] ?? ""
                              : "LipStick",
                          style: AppTextstyle.semiBold.copyWith(
                            fontSize: 16,
                          ),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const SizedBox(),
                !widget.isFeature
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: widget.item != null
                            ? SizedBox(
                                height: 35,
                                child: HtmlWidget(
                                  widget.item['details'] ?? "",
                                  textStyle: AppTextstyle.extraLight.copyWith(
                                    fontSize: 12,
                                    color: AppColors.grayColor,
                                  ),
                                ),
                              )
                            : Text(
                                "Details",
                                style: AppTextstyle.extraLight.copyWith(
                                  fontSize: 12,
                                  color: AppColors.grayColor,
                                ),
                                textDirection: Get.locale == 'ar'
                                    ? ui.TextDirection.rtl
                                    : ui.TextDirection.ltr,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                      )
                    : const SizedBox(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // RatingBar(
                    // filledColor: AppColors.blackColor,
                    // isHalfAllowed: true,
                    // halfFilledIcon: Icons.star_half,
                    // halfFilledColor: AppColors.blackColor,
                    // filledIcon: Icons.star,
                    // emptyIcon: Icons.star_border,
                    // onRatingChanged: (value) => debugPrint('$value'),
                    // initialRating: 4.5,
                    // maxRating: 5,
                    // size: 20,
                    // ),
                    RatingBar(
                      filledColor: Colors.black,
                      isHalfAllowed: true,
                      halfFilledIcon: Icons.star_half,
                      halfFilledColor: Colors.black,
                      filledIcon: Icons.star,
                      emptyIcon: Icons.star_border,
                      // onRatingChanged: (value) {
                      //   rating.value = value; // Update rating correctly
                      // },
                      onRatingChanged: (value) => debugPrint('$value'),
                      initialRating: widget.rating ?? 0,
                      maxRating: 5,
                      size: 20,
                    ),
                    Text(
                      "(${widget.ratingCount ?? 0})",
                      // " (524)",
                      style: AppTextstyle.extraLight.copyWith(
                        fontSize: 10,
                        color: AppColors.lightBlackColor,
                      ),
                      textDirection: Get.locale?.languageCode == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    )
                  ],
                ),
                widget.isFeature
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          widget.item['name'] ?? "LipStick",
                          style: AppTextstyle.semiBold.copyWith(
                            fontSize: 16,
                          ),
                          textDirection: Get.locale == 'ar'
                              ? ui.TextDirection.rtl
                              : ui.TextDirection.ltr,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const SizedBox(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 3),
                      child: CommonCurrency(),
                    ),
                    Text(
                      widget.item != null
                          ? "${widget.item['unit_price']}"
                          : "15.00",
                      style: AppTextstyle.semiBold.copyWith(
                        fontSize: 20,
                      ),
                      textDirection: Get.locale == 'ar'
                          ? ui.TextDirection.rtl
                          : ui.TextDirection.ltr,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                widget.isNew == true || widget.isSpecial == true
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: SizedBox(
                          height: 40,
                          child: Obx(() {
                            return cartController.isQuantitySelected[itemId] ==
                                    true
                                ? CommonQuantitySelection(
                                    quantity:
                                        cartController.quantities[itemId] ?? 1,
                                    onIncrease: () =>
                                        cartController.increaseQuantity(itemId),
                                    onDecrease: () =>
                                        cartController.decreaseQuantity(itemId),
                                  )
                                : CommonButton(
                                    title: "add_to_bag",
                                    ontap: () {
                                      cartController.addToCart(
                                          itemId.toString(), "1");
                                      cartController
                                          .toggleQuantitySelection(itemId);
                                    },
                                    icon: AppImages.whitecart,
                                    isRight: true,
                                  );
                          }),
                        ),
                      )
                    : widget.isFeature == false &&
                            widget.isNew == false &&
                            widget.isSpecial == false
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SizedBox(
                              height: 40,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Obx(() {
                                      return cartController
                                                  .isQuantitySelected[itemId] ==
                                              true
                                          ? CommonQuantitySelection(
                                              quantity: cartController
                                                      .quantities[itemId] ??
                                                  1,
                                              onIncrease: () => cartController
                                                  .increaseQuantity(itemId),
                                              onDecrease: () => cartController
                                                  .decreaseQuantity(itemId),
                                            )
                                          : CommonButton(
                                              title: "add_to_bag",
                                              ontap: () {
                                                cartController.addToCart(
                                                    itemId.toString(), "1");
                                                cartController
                                                    .toggleQuantitySelection(
                                                        itemId);
                                              },
                                              isRight: true,
                                              bgColor: widget.isBlack!
                                                  ? AppColors.blackColor
                                                  : Colors.transparent,
                                              textColor: widget.isBlack!
                                                  ? AppColors.whiteColor
                                                  : AppColors.blackColor,
                                              borderColor: AppColors.blackColor,
                                            );
                                    }),
                                  ),
                                  widget.isFavorite!
                                      ? const SizedBox()
                                      : Padding(
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          child: Container(
                                            height: 40,
                                            width: 41,
                                            decoration: BoxDecoration(
                                              color: AppColors.blackColor,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: CommonIcon(
                                                icon: AppImages.whitecart,
                                                onTap: () => cartController
                                                    .toggleQuantitySelection(
                                                        itemId),
                                                iconColor: AppColors.whiteColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          )
                        : const SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
