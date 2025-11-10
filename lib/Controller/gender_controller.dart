// import 'package:get/get.dart';
//
// import '../model/lookup_model.dart';
// import '../model/profile_model.dart';
// import './lookup_controller.dart';
// import './profile_controller.dart';
//
// class GenderIdentityController extends GetxController {
//   var selectedGender = Rxn<LookupItem>();
//   var isLoading = false.obs;
//   var errorMessage = ''.obs;
//   var updateStatus = ''.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _initializeSelectedGender();
//   }
//
//   void _initializeSelectedGender() {
//     final lookupController = Get.find<LookupController>();
//     final profileController = Get.find<ProfileController>();
//     final profile = profileController.userProfile.value;
//
//     if (profile != null && profile.genderIdentityId != null) {
//       final currentGender = lookupController.getGenderIdentityById(
//         profile.genderIdentityId,
//       );
//       if (currentGender != null) {
//         selectedGender.value = currentGender;
//         print('✅ Initialized selected gender: ${currentGender.name}');
//       }
//     }
//   }
//
//   void setGender(LookupItem gender) {
//     selectedGender.value = gender;
//     print('🎯 Gender selected: ${gender.name}');
//   }
//
//   Future<bool> updateGenderIdentity() async {
//     if (selectedGender.value == null) {
//       errorMessage.value = 'Please select a gender';
//       return false;
//     }
//
//     try {
//       isLoading.value = true;
//       errorMessage.value = '';
//       updateStatus.value = 'Updating gender...';
//
//       final genderId = selectedGender.value!.id;
//       final genderName = selectedGender.value!.name;
//
//       print('💾 Saving gender identity: $genderId - $genderName');
//
//       // Try to update via API first
//       final lookupController = Get.find<LookupController>();
//       final apiResponse = await lookupController.updateGenderIdentity(genderId);
//
//       if (apiResponse.status) {
//         print('✅ Gender identity updated successfully via API');
//         updateStatus.value = 'Gender updated successfully!';
//
//         // Update local profile
//         _updateLocalProfile(genderId, genderName);
//         return true;
//       } else {
//         // If API fails, update locally as fallback
//         print('⚠️ API update failed, saving locally: ${apiResponse.message}');
//         _updateLocalProfile(genderId, genderName);
//         updateStatus.value = 'Saved locally (API unavailable)';
//         return true; // Still return true since we saved locally
//       }
//     } catch (e) {
//       // If all else fails, still update locally
//       print('❌ Error updating gender, saving locally: $e');
//       if (selectedGender.value != null) {
//         _updateLocalProfile(
//           selectedGender.value!.id,
//           selectedGender.value!.name,
//         );
//       }
//       updateStatus.value = 'Saved locally (Network error)';
//       return true; // Return true since we have a local fallback
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void _updateLocalProfile(int genderId, String genderName) {
//     try {
//       final profileController = Get.find<ProfileController>();
//
//       // Update the profile controller's local data using the public method
//       final currentProfile = profileController.userProfile.value;
//       if (currentProfile != null) {
//         profileController.userProfile.value = UserProfile(
//           userId: currentProfile.userId,
//           displayName: currentProfile.displayName,
//           birthday: currentProfile.birthday,
//           pronouns: currentProfile.pronouns,
//           countryCode: currentProfile.countryCode,
//           city: currentProfile.city,
//           lat: currentProfile.lat,
//           lng: currentProfile.lng,
//           genderIdentityId: genderId, // Updated gender
//           sexualityId: currentProfile.sexualityId,
//           romanceTypeId: currentProfile.romanceTypeId,
//           bio: currentProfile.bio,
//           isVerified: currentProfile.isVerified,
//           verifiedAt: currentProfile.verifiedAt,
//           mainMediaId: currentProfile.mainMediaId,
//           privacy: currentProfile.privacy,
//           lookingFor: currentProfile.lookingFor,
//           interests: currentProfile.interests,
//           vibes: currentProfile.vibes,
//         );
//       }
//
//       print('✅ Gender updated locally: $genderName');
//
//       // Also update the lookup controller's display
//       final lookupController = Get.find<LookupController>();
//       final updatedGender = lookupController.getGenderIdentityById(genderId);
//       if (updatedGender != null) {
//         selectedGender.value = updatedGender;
//       }
//     } catch (e) {
//       print('❌ Error updating local profile: $e');
//     }
//   }
// }
