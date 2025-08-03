import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'dart:ui' as ui;
import 'package:bolver/widgets/app_bar.dart';
import 'package:bolver/widgets/common_image_widget.dart';
import 'package:bolver/widgets/expansion_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailScreen extends StatefulWidget {
  final Map<String, dynamic> categoryData;
  const CategoryDetailScreen({super.key, required this.categoryData});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      // appBar: appBar("makeup"),
      appBar: appBar(widget.categoryData["name"]),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height / 6,
                width: Get.width,
                child: CustomImageWidget(
                  image: widget.categoryData['icon_full_url']['path'],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 15, bottom: 20),
                child: Text(
                  tr("${widget.categoryData["slug"]}"),
                  style: AppTextstyle.regular.copyWith(
                    fontSize: 16,
                    color: AppColors.lightBlackColor,
                  ),
                  textDirection: Get.locale == 'ar'
                      ? ui.TextDirection.rtl
                      : ui.TextDirection.ltr,
                ),
              ),
              Column(
                children: List.generate(
                  widget.categoryData["childes"].length,
                  (index) {
                    debugPrint(
                        "length===>${widget.categoryData["childes"].length}");
                    List<String> menuItems = (widget.categoryData["childes"]
                            [index]["childes"] as List)
                        .map((child) => child["name"].toString())
                        .toList();
                    return ExpansionView(
                      title: '${widget.categoryData["childes"][index]["name"]}',
                      menu: menuItems,
                    );
                  },
                ),
              )
              // const ExpansionView(
              //   title: "Face",
              //   menu: [
              //     "Foundation",
              //     "Consealer",
              //     "Powder",
              //     "Primer",
              //     "Bronzer",
              //     "Blush",
              //   ],
              // ),
              // const ExpansionView(
              //   title: "Lips",
              //   menu: [
              //     "Eyebrow Dye",
              //     "Eyebrow Pencil",
              //   ],
              // ),
              // const ExpansionView(
              //   title: "Eyes",
              //   menu: [
              //     'Mascara',
              //     "False Eyelashes",
              //   ],
              // ),
              // const ExpansionView(
              //   title: "Eyebrows",
              //   menu: [
              //     "Eyebrow Dye",
              //     "Eyebrow Pencil",
              //   ],
              // ),
              // const ExpansionView(
              //   title: "Palettes",
              //   menu: [
              //     "Eyebrow Dye",
              //     "Eyebrow Pencil",
              //   ],
              // ),
              // const ExpansionView(
              //   title: "Cosmetic Sets",
              //   menu: [
              //     "Eyebrow Dye",
              //     "Eyebrow Pencil",
              //   ],
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
