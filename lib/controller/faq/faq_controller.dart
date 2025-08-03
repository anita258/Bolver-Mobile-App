import 'dart:convert';

import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class FaqController extends GetxController {
  RxInt index = 0.obs;
  var expandedIndex = (-1).obs;
  var faqs = <Map<String, String>>[
    {
      "question": "How do I make a purchase?",
      "answer":
          "When you find a product you want to purchase, tap on it to view the product’s details. Check the price, description, and available options (If applicable), and then tap (Add to Bag) button. Follow the on-screen instructions to complete the purchase, including providing shipping details and payment information."
    },
    {
      "question": "What payment methods are accepted?",
      "answer": "We accept credit/debit cards, UPI, and online wallets."
    },
    {
      "question": "How do I track my order?",
      "answer":
          "Go to 'My Orders' in your profile and select the order to track."
    },
    {
      "question": "Can I cancel or return an order?",
      "answer":
          "Yes, you can cancel an order before it is shipped. Returns are accepted within 7 days of delivery."
    },
  ].obs;
  var searchText = "".obs;
  RxBool isFaqs = false.obs;
  final faqsList = List.empty().obs;



  getFAQ() async {
    try {
      isFaqs.value = true;

      var data = await RestServices.getDioHttpMethod(
          url: "${AppConstants.endPoint}${AppConstants.faqs}");
      debugPrint("faq========$data");

      var result = jsonDecode(data);
      faqsList.clear();

      // Check if the 'response' and 'data' fields exist in the response
      if (result['response'] != null && result['response']['data'] != null) {
        var faqData = result['response']['data'];

        // If 'data' is not empty, assign it to faqsList
        if (faqData.isNotEmpty) {
          faqsList.assignAll(faqData);
        } else {
          debugPrint("No FAQs found or data is empty.");
        }
      } else {
        debugPrint("Response or data is null.");
      }

      debugPrint("faqs length======${faqsList.length}");
    } catch (e) {
      debugPrint("Exception 1======$e");
    } finally {
      isFaqs.value = false;
    }
  }



  customInit() async {
    await getFAQ();
  }
}
