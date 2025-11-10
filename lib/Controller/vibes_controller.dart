// import 'package:get/get.dart';
//
// import '../model/lookup_model.dart';
// import 'lookup_controller.dart';
// import 'profile_controller.dart';
//
// class VibesController extends GetxController {
//   final RxList<LookupItem> selectedVibes = <LookupItem>[].obs;
//   final RxList<LookupItem> allVibes = <LookupItem>[].obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 VibesController initialized');
//     _loadVibesData();
//   }
//
//   void _loadVibesData() {
//     try {
//       final lookupController = Get.find<LookupController>();
//       allVibes.value = lookupController.vibes;
//
//       final profileController = Get.find<ProfileController>();
//       final userVibes = profileController.userVibes;
//
//       // Convert user vibes to LookupItems
//       selectedVibes.value = userVibes.map((userVibe) {
//         return lookupController.vibes.firstWhere(
//           (vibe) => vibe.id == userVibe.id,
//           orElse: () => LookupItem(
//             id: userVibe.id,
//             name: userVibe.name,
//             type: 'vibe',
//             code: '',
//           ),
//         );
//       }).toList();
//
//       print(
//         '✅ Loaded ${allVibes.length} vibes, ${selectedVibes.length} selected',
//       );
//     } catch (e) {
//       print('❌ Error loading vibes data: $e');
//     }
//   }
//
//   void toggleVibe(LookupItem vibe) {
//     if (selectedVibes.contains(vibe)) {
//       selectedVibes.remove(vibe);
//       print('➖ Vibe removed: ${vibe.name}');
//     } else {
//       selectedVibes.add(vibe);
//       print('➕ Vibe added: ${vibe.name}');
//     }
//   }
//
//   Future<bool> updateVibes() async {
//     if (selectedVibes.isEmpty) {
//       print('❌ No vibes selected');
//       return false;
//     }
//
//     try {
//       final profileController = Get.find<ProfileController>();
//       final success = await profileController.updateVibes(selectedVibes);
//
//       if (success) {
//         print(
//           '✅ Vibes updated successfully: ${selectedVibes.map((v) => v.name).toList()}',
//         );
//         return true;
//       } else {
//         print('❌ Failed to update vibes');
//         return false;
//       }
//     } catch (e) {
//       print('❌ Error updating vibes: $e');
//       return false;
//     }
//   }
//
//   void clearSelection() {
//     selectedVibes.clear();
//     print('🗑️ All vibes cleared');
//   }
//
//   List<String> get selectedVibeNames =>
//       selectedVibes.map((vibe) => vibe.name).toList();
// }
