import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:bolver/widgets/order_status.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:get/get.dart';
import 'package:bolver/config/app_colors.dart';
import 'package:bolver/controller/order/track_order_controller.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key});

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {
  final TrackOrderController controller = Get.put(TrackOrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar('track_order'),
      body: Stack(
        children: [
          GetBuilder<TrackOrderController>(
            builder: (_) {
              return GoogleMap(
                onMapCreated: controller.onMapCreated,
                initialCameraPosition: CameraPosition(
                  target: controller.currentLocation.value,
                  zoom: 14.0,
                ),
                markers: controller.getMarkers(),
                polylines: {
                  Polyline(
                    polylineId: const PolylineId("route"),
                    points: [
                      controller.currentLocation.value,
                      controller.orderLocation.value,
                      controller.destination.value,
                    ],
                    color: AppColors.blackColor,
                    width: 4,
                  ),
                },
              );
            },
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.25,
            minChildSize: 0.25,
            maxChildSize: 0.6,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(color: AppColors.lightBlack, blurRadius: 4),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListTile(
                                leading: CommonIcon(
                                  icon: AppImages.callStaffNew,
                                  height: 32,
                                  width: 32,
                                  iconColor: AppColors.pinkColor,
                                  onTap: () {},
                                ),
                                title: Text(
                                  tr(
                                    "call_delivery_staff",
                                  ),
                                ),
                                onTap: () {},
                              ),
                              ListTile(
                                leading: CommonIcon(
                                  icon: AppImages.schedule,
                                  iconColor: AppColors.pinkColor,
                                  height: 32,
                                  width: 32,
                                  onTap: () {},
                                ),
                                title:  Text(tr("view_estimated_schedule",),),
                                onTap: () {},
                              ),
                              const Divider(),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  tr("order_status"),
                                  style: AppTextstyle.semiBold.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              const SizedBox(height: 8),
                              OrderStatus(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
