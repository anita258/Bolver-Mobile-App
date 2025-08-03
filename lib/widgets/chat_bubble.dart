import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isSentByMe;
  final String? time;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isSentByMe,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          isSentByMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Align(
          alignment: isSentByMe ? Alignment.centerRight : Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.6,
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              decoration: BoxDecoration(
                color: isSentByMe ? AppColors.pinkColor : AppColors.lightPink1,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(12),
                  topRight: const Radius.circular(12),
                  bottomLeft:
                      isSentByMe ? const Radius.circular(12) : Radius.zero,
                  bottomRight:
                      isSentByMe ? Radius.zero : const Radius.circular(12),
                ),
              ),
              child: Text(
                text,
                style: AppTextstyle.regular.copyWith(
                  color:
                      isSentByMe ? AppColors.whiteColor : AppColors.blackColor,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ),
            ),
          ),
        ),
        if (time != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              time!,
              style: AppTextstyle.regular.copyWith(
                fontSize: 12,
                color: AppColors.greyColor,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
          ),
      ],
    );
  }
}
