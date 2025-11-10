// import 'package:get/get.dart';
//
// import '../model/lookup_model.dart';
// import '../model/profile_model.dart';
// import 'lookup_controller.dart';
// import 'profile_controller.dart';
//
// class LookingController extends GetxController {
//   final Rx<LookupItem?> selectedLooking = Rx<LookupItem?>(null);
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 LookingController initialized');
//     _loadCurrentLooking();
//   }
//
//   void _loadCurrentLooking() {
//     try {
//       final profileController = Get.find<ProfileController>();
//       final userLookingFor = profileController.userLookingFor;
//
//       if (userLookingFor.isNotEmpty) {
//         // Take only the first item to ensure single selection
//         final firstLookingFor = userLookingFor.first;
//         final lookupController = Get.find<LookupController>();
//         final currentLooking = lookupController.getLookingForById(
//           firstLookingFor.id,
//         );
//         selectedLooking.value = currentLooking;
//         print('✅ Loaded current looking for: ${currentLooking?.name}');
//
//         // If there are multiple items, update the backend to only keep the first one
//         if (userLookingFor.length > 1) {
//           print(
//             '⚠️ Multiple looking for items found, keeping only the first one',
//           );
//           _cleanupMultipleSelections(
//             currentLooking ?? _convertToLookupItem(firstLookingFor),
//           );
//         }
//       }
//     } catch (e) {
//       print('❌ Error loading current looking for: $e');
//     }
//   }
//
//   // Convert LookingFor to LookupItem
//   LookupItem _convertToLookupItem(LookingFor lookingFor) {
//     return LookupItem(
//       id: lookingFor.id,
//       name: lookingFor.name,
//       code: lookingFor.code,
//       type: '',
//     );
//   }
//
//   void _cleanupMultipleSelections(LookupItem firstItem) async {
//     try {
//       final profileController = Get.find<ProfileController>();
//       await profileController.updateLookingFor([firstItem]);
//       print('✅ Cleaned up multiple selections, kept only: ${firstItem.name}');
//     } catch (e) {
//       print('❌ Error cleaning up multiple selections: $e');
//     }
//   }
//
//   void setLookingType(LookupItem? lookingType) {
//     selectedLooking.value = lookingType;
//     if (lookingType != null) {
//       print('🎯 Looking for selected: ${lookingType.name}');
//     }
//   }
//
//   Future<bool> updateLooking() async {
//     if (selectedLooking.value == null) {
//       print('❌ No looking for option selected');
//       return false;
//     }
//
//     try {
//       final profileController = Get.find<ProfileController>();
//       // Always pass only one item to enforce single selection
//       final success = await profileController.updateLookingFor([
//         selectedLooking.value!,
//       ]);
//
//       if (success) {
//         print(
//           '✅ Looking for updated successfully: ${selectedLooking.value!.name}',
//         );
//         return true;
//       } else {
//         print('❌ Failed to update looking for');
//         return false;
//       }
//     } catch (e) {
//       print('❌ Error updating looking for: $e');
//       return false;
//     }
//   }
//
//   void clearSelection() {
//     selectedLooking.value = null;
//     print('🗑️ Looking for selection cleared');
//   }
//
//   String get currentLookingName => selectedLooking.value?.name ?? 'Not set';
// }
