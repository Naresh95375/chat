// import 'package:get/get.dart';
//
// import '../model/lookup_model.dart';
// import 'lookup_controller.dart';
// import 'profile_controller.dart';
//
// class RomanceTypeController extends GetxController {
//   final Rx<LookupItem?> selectedRomanceType = Rx<LookupItem?>(null);
//   final RxBool isLoading = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 RomanceTypeController initialized');
//     _loadCurrentRomanceType();
//   }
//
//   void _loadCurrentRomanceType() {
//     try {
//       final profileController = Get.find<ProfileController>();
//       final currentRomanceTypeId =
//           profileController.userProfile.value?.romanceTypeId;
//
//       if (currentRomanceTypeId != null) {
//         final lookupController = Get.find<LookupController>();
//         final currentRomanceType = lookupController.getRomanceTypeById(
//           currentRomanceTypeId,
//         );
//         selectedRomanceType.value = currentRomanceType;
//         print('✅ Loaded current romance type: ${currentRomanceType?.name}');
//       }
//     } catch (e) {
//       print('❌ Error loading current romance type: $e');
//     }
//   }
//
//   void setRomanceType(LookupItem? romanceType) {
//     selectedRomanceType.value = romanceType;
//     if (romanceType != null) {
//       print('🎯 Romance type selected: ${romanceType.name}');
//     }
//   }
//
//   Future<bool> updateRomanceType() async {
//     if (selectedRomanceType.value == null) {
//       print('❌ No romance type selected');
//       return false;
//     }
//
//     isLoading.value = true;
//
//     try {
//       final profileController = Get.find<ProfileController>();
//       final success = await profileController.updateRomanceType(
//         selectedRomanceType.value!,
//       );
//
//       if (success) {
//         print(
//           '✅ Romance type updated successfully: ${selectedRomanceType.value!.name}',
//         );
//         return true;
//       } else {
//         print('❌ Failed to update romance type');
//         return false;
//       }
//     } catch (e) {
//       print('❌ Error updating romance type: $e');
//       return false;
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void clearSelection() {
//     selectedRomanceType.value = null;
//     print('🗑️ Romance type selection cleared');
//   }
//
//   String get currentRomanceTypeName =>
//       selectedRomanceType.value?.name ?? 'Not set';
// }
