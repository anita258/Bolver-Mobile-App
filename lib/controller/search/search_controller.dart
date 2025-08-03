// import 'dart:convert';
// import 'dart:async';
// import 'package:bolver/config/app_constants.dart';
// import 'package:bolver/utils/rest_service.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class SearchBolverController extends GetxController {
//   final searchController = TextEditingController().obs;
//
//   RxBool isSearch = false.obs;
//   final searchList = List.empty().obs;
//
//   RxBool isSuggestion = false.obs;
//   final suggestionList = List.empty().obs;
//
//
//   Timer? _debounce;
//
//
//   void clearSearch() {
//     searchList.clear();
//     searchController.value = "";
//   }
//
//
//   Future<void> getSearchByText(String query) async {
//     try {
//       isSearch.value = true;
//       searchList.clear();
//
//       final url = "${AppConstants.endPoint}${AppConstants.searchByText}?guest_id=1&name=$query&limit=10&offset=1";
//       debugPrint("API Request: $url");
//
//       var data = await RestServices.getDioHttpMethod(
//         includeHeaders: true,
//         url: url,
//       );
//
//       debugPrint("Raw API Response: $data");
//
//       if (data.isEmpty || data == "Something Went Wrong") {
//         debugPrint("Error: API returned an empty or failed response");
//         return;
//       }
//
//       late Map<String, dynamic> result;
//       try {
//         result = jsonDecode(data);
//       } catch (e) {
//         debugPrint("JSON Decode Error: $e");
//         return;
//       }
//
//       if (result.containsKey('products')) {
//         final products = result['products'];
//
//         if (products != null && products is List) {
//           searchList.assignAll(products);
//           debugPrint("Product list updated successfully. Total: ${searchList.length}");
//         } else {
//           debugPrint("Warning: 'products' key is null, assigning empty list.");
//           searchList.assignAll([]);
//         }
//       } else {
//         debugPrint("Error: 'products' key missing in response.");
//       }
//     } catch (e) {
//       debugPrint("Exception: $e");
//     } finally {
//       isSearch.value = false;
//     }
//   }
//
//
//   //https://beta.bolverusa.com/api/v1/products/suggestion-product?guest_id=1&name=brush&limit=10&offset=1
//   getSuggestion() async {
//     try {
//       isSuggestion.value = true;
//
//       const url = "${AppConstants.endPoint}${AppConstants.suggestion}?guest_id=1&name=brush&limit=10&offset=1";
//
//       var data = await RestServices.getDioHttpMethod(url: url);
//       debugPrint("v========$data");
//
//       var result = jsonDecode(data);
//
//       suggestionList.clear();
//
//       if (result.isNotEmpty && result['products'] is List) {
//         suggestionList.assignAll(result['products']);
//       }
//
//       debugPrint("suggestion length======${suggestionList.length}");
//     } catch (e) {
//       debugPrint("Exception======$e");
//     } finally {
//       isSuggestion.value = false;
//     }
//   }
//
//   customInit() async {
//     await getSuggestion();
//   }
//
// }
import 'dart:convert';
import 'dart:async';
import 'package:bolver/config/app_constants.dart';
import 'package:bolver/utils/rest_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchBolverController extends GetxController {
  final  searchController = TextEditingController().obs; // ✅ Fix
  RxBool isSearch = false.obs;
  final searchList = <dynamic>[].obs;
  var searchText = "".obs; // Add this line


  RxBool isSuggestion = false.obs;
  final suggestionList = <dynamic>[].obs;

  Future<void> getSearchByText(String query) async {
    try {
      isSearch.value = true;
      searchList.clear();
      final url =
          "${AppConstants.endPoint}${AppConstants.searchByText}?guest_id=1&name=$query&limit=10&offset=1";
      debugPrint("API Request: $url");
      var data = await RestServices.getDioHttpMethod(
        includeHeaders: true,
        url: url,
      );
      debugPrint("Raw API Response: $data");
      if (data.isEmpty || data == "Something Went Wrong") {
        debugPrint("Error: API returned an empty or failed response");
        return;
      }
      late Map<String, dynamic> result;
      try {
        result = jsonDecode(data);
      } catch (e) {
        debugPrint("JSON Decode Error: $e");
        return;
      }
      if (result.containsKey('products')) {
        final products = result['products'];

        if (products != null && products is List) {
          searchList.assignAll(products);
          debugPrint(
              "Product list updated successfully. Total: ${searchList.length}");
        } else {
          debugPrint("Warning: 'products' key is null, assigning empty list.");
          searchList.assignAll([]);
        }
      } else {
        debugPrint("Error: 'products' key missing in response.");
      }
    } catch (e) {
      debugPrint("Exception: $e");
    } finally {
      isSearch.value = false;
    }
  }

  getSuggestion(String? searchText) async {
    try {
      isSuggestion.value = true;

      String queryName = (searchText != null && searchText.isNotEmpty) ? searchText : "brush";


      // const url = "${AppConstants.endPoint}${AppConstants.suggestion}?guest_id=1&name=brush&limit=10&offset=1";
      final url =
          "${AppConstants.endPoint}${AppConstants.suggestion}?guest_id=1&name=$queryName&limit=10&offset=1";

      var data = await RestServices.getDioHttpMethod(url: url);
      debugPrint("v========$data");

      var result = jsonDecode(data);

      suggestionList.clear();

      if (result.isNotEmpty && result['products'] is List) {
        suggestionList.assignAll(result['products']);
      }

      debugPrint("suggestion length======${suggestionList.length}");
    } catch (e) {
      debugPrint("Exception======$e");
    } finally {
      isSuggestion.value = false;
    }
  }

  customInit() async {
    await getSuggestion(searchText.value);
  }
}
