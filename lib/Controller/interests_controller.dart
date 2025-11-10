// // lib/controller/interests_controller.dart
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
//
// import '../api/api.dart';
// import '../model/interests_model.dart';
// import 'profile_controller.dart';
//
// class InterestController extends GetxController {
//   final ApiService _apiService = ApiService(
//     userId: '2',
//     authKey: 'ef3f608350b95048a811a0537013dfc918f9900eacb7c1f1d3cbeaac88e6c7f0',
//   );
//
//   static const int maxInterests = 5;
//
//   // Observable variables
//   var interestCategories = <InterestCategory>[].obs;
//   var categoryInterests = <int, List<Interest>>{}.obs;
//   var selectedInterests = <Interest>[].obs;
//   var isLoading = false.obs;
//   var expandedItems = <String, bool>{}.obs;
//   var errorMessage = ''.obs;
//
//   bool get canSelectMore => selectedInterests.length < maxInterests;
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 InterestController initialized');
//     // Use delayed initialization
//     Future.delayed(const Duration(milliseconds: 300), () {
//       loadInterestData();
//     });
//   }
//
//   Future<void> loadInterestData() async {
//     isLoading.value = true;
//     errorMessage.value = '';
//
//     try {
//       print('📥 Loading interest categories...');
//
//       final categoriesResponse = await _apiService.getInterestCategories();
//       if (categoriesResponse.status && categoriesResponse.data != null) {
//         interestCategories.value = categoriesResponse.data!;
//         print('✅ Loaded ${interestCategories.length} categories');
//
//         await _loadAllCategoryInterests();
//       } else {
//         throw Exception(
//           'Failed to load categories: ${categoriesResponse.message}',
//         );
//       }
//
//     } catch (e) {
//       errorMessage.value = 'Failed to load interests: $e';
//       print('❌ Error loading interest data: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//
//   Future<void> _loadAllCategoryInterests() async {
//     try {
//       for (final category in interestCategories) {
//         print(
//           '📥 Loading interests for category: ${category.name} (ID: ${category.id})',
//         );
//
//         final interestsResponse = await _apiService.getInterestsByCategory(
//           category.id,
//         );
//         if (interestsResponse.status && interestsResponse.data != null) {
//           categoryInterests[category.id] = interestsResponse.data!;
//           print(
//             '✅ Loaded ${interestsResponse.data!.length} interests for ${category.name}',
//           );
//         }
//       }
//     } catch (e) {
//       print('❌ Error loading category interests: $e');
//     }
//   }
//
//   List<Interest> getInterestsForCategory(int categoryId) {
//     return categoryInterests[categoryId] ?? [];
//   }
//
//   void toggleDropdown(String categoryName) {
//     expandedItems[categoryName] = !(expandedItems[categoryName] ?? false);
//     expandedItems.refresh();
//   }
//
//   bool isInterestSelected(Interest interest) {
//     return selectedInterests.any((selected) => selected.id == interest.id);
//   }
//
//   void toggleInterest(Interest interest) {
//     if (isInterestSelected(interest)) {
//       selectedInterests.removeWhere((item) => item.id == interest.id);
//       print('➖ Removed interest: ${interest.name}');
//     } else if (canSelectMore) {
//       selectedInterests.add(interest);
//       print('➕ Added interest: ${interest.name}');
//     } else {
//       _showLimitReachedToast();
//     }
//   }
//
//   Future<bool> updateInterests() async {
//     if (selectedInterests.isEmpty) {
//       Fluttertoast.showToast(msg: "Please select at least one interest");
//       return false;
//     }
//
//     isLoading.value = true;
//
//     try {
//       print(
//         '📤 Updating interests with IDs: ${selectedInterests.map((i) => i.id).toList()}',
//       );
//
//       final List<Interest> interestsList = selectedInterests.toList();
//       final interestIds = interestsList.map((interest) => interest.id).toList();
//
//       final response = await _apiService.updateUserInterests(interestIds);
//
//       if (response.status) {
//         print('✅ Interests updated successfully');
//         Fluttertoast.showToast(
//           msg: "Interests updated successfully!",
//           backgroundColor: Colors.green,
//         );
//         return true;
//       } else {
//         throw Exception('Failed to update interests: ${response.message}');
//       }
//     } catch (e) {
//       print('❌ Error updating interests: $e');
//       Fluttertoast.showToast(
//         msg: "Failed to update interests",
//         backgroundColor: Colors.red,
//       );
//       return false;
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   Future<void> loadUserInterests() async {
//     try {
//       print('📥 Loading user interests...');
//       final profileController = Get.find<ProfileController>();
//
//       final List<Interest> userInterests = profileController.userInterests
//           .toList();
//       selectedInterests.assignAll(userInterests);
//
//       print('✅ Loaded ${selectedInterests.length} user interests');
//     } catch (e) {
//       print('❌ Error loading user interests: $e');
//     }
//   }
//
//   void clearSelections() {
//     selectedInterests.clear();
//     print('🗑️ Cleared all interest selections');
//   }
//
//   void _showLimitReachedToast() {
//     Fluttertoast.showToast(
//       msg: "Maximum $maxInterests interests allowed",
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.black87,
//       textColor: Colors.white,
//       fontSize: 14.0,
//     );
//   }
// }
