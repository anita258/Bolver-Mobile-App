import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:bolver/utils/rest_service.dart';

class ReviewController extends GetxController {
  var isLoading = false.obs;
  var reviews = <dynamic>[].obs;
  var averageRating = 0.0.obs;
  var totalRatings = 0.obs;
  var ratingsDistribution = <int>[0, 0, 0, 0, 0].obs;

  final nameController = TextEditingController(text: '').obs;
  var rating = 0.obs;
  void updateRating(int newRating) {
    rating.value = newRating;
  }

  Future<void> getReviews(int productId) async {
    try {
      isLoading.value = true;
      var data = await RestServices.getDioHttpMethod(
          url: "https://beta.bolverusa.com/api/v1/products/reviews/$productId");

      var result = jsonDecode(data);
      debugPrint("Review API Response: $result");

      reviews.clear();
      if (result is List && result.isNotEmpty) {
        reviews.assignAll(result);
        calculateAverageRating();
      } else {
        debugPrint("No reviews found or invalid data format.");
        averageRating.value = 0.0;
        totalRatings.value = 0;
        ratingsDistribution.value = [0, 0, 0, 0, 0];
      }

      debugPrint("Reviews List Length: ${reviews.length}");
    } catch (e) {
      debugPrint("Exception while fetching reviews: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void calculateAverageRating() {
    if (reviews.isEmpty) {
      averageRating.value = 0.0;
      totalRatings.value = 0;
      ratingsDistribution.value = [0, 0, 0, 0, 0];
      return;
    }

    double sum = 0;
    List<int> tempDistribution = [0, 0, 0, 0, 0];

    for (var review in reviews) {
      if (review is Map<String, dynamic> && review.containsKey('rating')) {
        int rating = review['rating']?.toInt() ?? 0;
        if (rating >= 1 && rating <= 5) {
          tempDistribution[5 - rating]++;
        }
        sum += rating;
      }
    }

    totalRatings.value = reviews.length;
    averageRating.value = sum / totalRatings.value;
    ratingsDistribution.value = tempDistribution;

    debugPrint("Calculated Average Rating: ${averageRating.value}");
    debugPrint("Total Ratings: ${totalRatings.value}");
    debugPrint("Ratings Distribution: ${ratingsDistribution.value}");
  }

  Future<void> customInit(int productId) async {
    await getReviews(productId);
  }
}
