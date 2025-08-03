import 'package:bolver/config/app_colors.dart';
import 'package:bolver/config/app_images.dart';
import 'package:bolver/config/app_textstyle.dart';
import 'package:bolver/widgets/chat_bubble.dart';
import 'package:bolver/widgets/common_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class CustomerServiceScreen extends StatelessWidget {
  const CustomerServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = [
      {"text": "Hello, good morning.", "isSentByMe": false, "time": "08:30 AM"},
      {
        "text":
            "I am a customer service, Is there anything I can help you with?",
        "isSentByMe": false,
        "time": "08:31 AM"
      },
      {
        "text": "Hi, I'm having problems with my orders & payment.",
        "isSentByMe": true,
        "time": "08:32 AM"
      },
      {"text": "Can you help me?", "isSentByMe": true, "time": "08:33 AM"},
      {"text": "Of course...", "isSentByMe": false, "time": "08:34 AM"},
      {
        "text":
            "Can you tell me the problem you are having? so I can help solve it.",
        "isSentByMe": false,
        "time": "08:35 AM"
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        elevation: 2,
        /// TODO : 21-02-25 my add code remove
        shadowColor: AppColors.blackColor.withOpacity(0.2),
        // shadowColor: AppColors.blackColor.withValues(alpha: 0.2),
        surfaceTintColor: AppColors.whiteColor,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.whiteColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "customer_service",
                textAlign: TextAlign.center,
                style: AppTextstyle.semiBold.copyWith(
                  fontSize: 22,
                ),
                textDirection: Get.locale == 'ar'
                    ? ui.TextDirection.rtl
                    : ui.TextDirection.ltr,
              ).tr(),
            ),
            Image.asset(
              AppImages.callStaff,
              width: 40,
              height: 40,
            ),
          ],
        ),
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Today",
              style: AppTextstyle.regular.copyWith(
                fontSize: 16,
                color: AppColors.blackColor,
              ),
              textDirection: Get.locale == 'ar'
                  ? ui.TextDirection.rtl
                  : ui.TextDirection.ltr,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  final isLastInGroup = index == messages.length - 1 ||
                      message["isSentByMe"] !=
                          messages[index + 1]["isSentByMe"];

                  return ChatBubble(
                    text: message["text"] as String,
                    isSentByMe: message["isSentByMe"] as bool,
                    time: isLastInGroup ? message["time"] as String : null,
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44,
                    width: 44,
                    child: TextField(
                      enabled: false,
                      decoration: InputDecoration(
                        hintText: tr("write_your_message"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(1),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    border: Border.all(
                      /// TODO : 21-02-25 my add code remove
                      color: AppColors.blackColor.withOpacity(0.2),
                      // color: AppColors.blackColor.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: CommonIcon(
                      icon: AppImages.mike,
                      onTap: () {},
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
