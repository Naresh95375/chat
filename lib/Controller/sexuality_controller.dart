// import 'package:get/get.dart';
//
// import '../model/lookup_model.dart';
// import 'lookup_controller.dart';
// import 'profile_controller.dart';
//
// class SexualityController extends GetxController {
//   final Rx<LookupItem?> selectedSexualityType = Rx<LookupItem?>(null);
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 SexualityController initialized');
//     _loadCurrentSexuality();
//   }
//
//   void _loadCurrentSexuality() {
//     try {
//       final profileController = Get.find<ProfileController>();
//       final currentSexualityId =
//           profileController.userProfile.value?.sexualityId;
//
//       if (currentSexualityId != null) {
//         final lookupController = Get.find<LookupController>();
//         final currentSexuality = lookupController.getSexualityById(
//           currentSexualityId,
//         );
//         selectedSexualityType.value = currentSexuality;
//         print('✅ Loaded current sexuality: ${currentSexuality?.name}');
//       }
//     } catch (e) {
//       print('❌ Error loading current sexuality: $e');
//     }
//   }
//
//   void setSexualityType(LookupItem? sexualityType) {
//     selectedSexualityType.value = sexualityType;
//     if (sexualityType != null) {
//       print('🎯 Sexuality selected: ${sexualityType.name}');
//     }
//   }
//
//   Future<bool> updateSexuality() async {
//     if (selectedSexualityType.value == null) {
//       print('❌ No sexuality selected');
//       return false;
//     }
//
//     try {
//       final profileController = Get.find<ProfileController>();
//       final success = await profileController.updateSexuality(
//         selectedSexualityType.value!,
//       );
//
//       if (success) {
//         print(
//           '✅ Sexuality updated successfully: ${selectedSexualityType.value!.name}',
//         );
//         return true;
//       } else {
//         print('❌ Failed to update sexuality');
//         return false;
//       }
//     } catch (e) {
//       print('❌ Error updating sexuality: $e');
//       return false;
//     }
//   }
//
//   void clearSelection() {
//     selectedSexualityType.value = null;
//     print('🗑️ Sexuality selection cleared');
//   }
//
//   String get currentSexualityName =>
//       selectedSexualityType.value?.name ?? 'Not set';
// }
