// ignore_for_file: library_private_types_in_public_api, unrelated_type_equality_checks
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/controller/order/order_controller.dart';
import 'package:bolver/view/account/track_order_screen.dart';
import 'package:bolver/widgets/show_review_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bolver/widgets/common_my_orders.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:ui' as ui;
import '../../config/app_textstyle.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  _MyOrdersScreenState createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  final orderController = Get.put(OrderController());
  @override
  void initState() {
    orderController.customInit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar('my_order'),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildTabButton('ongoing', 0),
                buildTabButton('complete', 1),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => orderController.selectedTabIndex.value == 0
                  ? buildOngoingOrders()
                  : buildCompletedOrders(),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabButton(String text, int index) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          orderController.selectedTabIndex.value = index;
        },
        child: Container(
          height: 44.0,
          width: MediaQuery.of(context).size.width / 2,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: orderController.selectedTabIndex.value == index
                ? const Color(0xFF49565C)
                : Colors.transparent,
          ),
          child: Text(
            text,
            style: TextStyle(
              color: orderController.selectedTabIndex.value == index
                  ? Colors.white
                  : const Color(0xFFBDBDBD),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ).tr(),
        ),
      ),
    );
  }

  Widget buildOngoingOrders() {
    if (orderController.isOngoingOrders.value) {
      return buildOngoingOrdersShimmer(); // ✅ Shimmer widget
    }

    if (orderController.ongoingOrdersList.isEmpty) {
      return Center(
        child: Text(
          tr("no_ongoing_orders"),
          style: AppTextstyle.regular.copyWith(
            fontSize: 14,
            color: AppColors.blackColor,
          ),
          textDirection:
              Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orderController.ongoingOrdersList.length,
      itemBuilder: (context, index) {
        final item = orderController.ongoingOrdersList[index];
        return Column(
          children: [
            for (var order in item['details'])
              CommonOrderCard(
                imageUrl: "",
                title: order['product_details']['name'],
                weight: order['product_details']['unit'],
                shade: "",
                quantity: order['product_details']['min_qty'].toString(),
                price: order['product_details']['unit_price'].toString(),
                status: item['order_status'],
                statusColor: AppColors.greenColor,
                buttonText: 'track_order',
                onButtonTap: () {
                  Get.to(
                    () => const TrackOrderScreen(),
                    transition: Transition.fadeIn,
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget buildCompletedOrders() {
    if (orderController.isCompletedOrders.value) {
      return buildOngoingOrdersShimmer(); // ✅ Shimmer widget
    }

    if (orderController.completedOrdersList.isEmpty) {
      return Center(
        child: Text(
          tr("no_completed_orders"),
          style: AppTextstyle.regular.copyWith(
            fontSize: 14,
            color: AppColors.blackColor,
          ),
          textDirection:
          Get.locale == 'ar' ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        ),
      );
      return const Center(child: Text("No Completed orders"));
    }

    return Obx(() => ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orderController.completedOrdersList.length,
      itemBuilder: (context, index) {
        final item = orderController.completedOrdersList[index];
        final reviews = item["reviews"] ?? [];

        return Column(
          children: [
            for (var order in item['details'])
              Builder(
                builder: (context) {
                  var matchingReview = reviews.firstWhere(
                        (review) => review["product_id"] == order["product_id"],
                    orElse: () => null, // Return null if no matching review found
                  );

                  // Extract the rating value from the review, default to 0.0 if null
                  double rating = matchingReview != null
                      ? double.tryParse(matchingReview["rating"].toString()) ?? 0.0
                      : 0.0;

                  return CommonOrderCard(
                    imageUrl: "",
                    title: order['product_details']['name'],
                    weight: order['product_details']['unit'],
                    shade: "",
                    quantity: order['product_details']['min_qty'].toString(),
                    price: order['product_details']['unit_price'].toString(),
                    status: item['order_status'],
                    statusColor: AppColors.greenColor,
                    buttonText: rating == 0 ? 'leave_review' : null,
                    rating: rating > 0 ? rating : 0.0,
                    updateReviewOnTab: () {
                      debugPrint("rating====>${rating}");
                      if (matchingReview != null) {
                        orderController.reviewController.text = matchingReview["comment"] ?? "";
                      } else {
                        orderController.reviewController.clear();
                      }
                      showReviewDialog(
                        context,
                        "${order["product_id"]}",
                        "${order["order_id"]}",
                        "${order["id"]}",
                        true,
                        rating,
                      );
                    },
                    showRating: rating > 0,
                    onButtonTap: () {
                      bool isUpdatingReview = rating > 0;
                      showReviewDialog(
                        context,
                        "${order["product_id"]}",
                        "${order["order_id"]}",
                        "${order["id"]}",
                        isUpdatingReview,
                        rating ?? 0.0,
                      );
                    },
                  );
                },
              ),
          ],
        );
      },
    ));
  }

  Widget buildOngoingOrdersShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5, // 5 shimmer items
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            height: 190,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      },
    );
  }
}
