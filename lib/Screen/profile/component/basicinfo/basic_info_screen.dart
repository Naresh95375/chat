// import 'package:chat_app/Screen/profile/component/basicinfo/locations_Screen.dart';
// import 'package:chat_app/Screen/profile/component/basicinfo/pronouns_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
//
// import '../../../../Controller/basicinfo.dart';
// import '../../../../Controller/birthday_controller.dart';
// import '../../../../Controller/profile_controller.dart'; // Import profile controller
// import 'birthday.dart';
// import 'name_screen.dart';
//
// class BasicInfoScreen extends StatelessWidget {
//   BasicInfoScreen({super.key});
//
//   final NameController controller = Get.put(NameController());
//   final BirthdayController birthdayController = Get.put(BirthdayController());
//   final ProfileController _profileController =
//       Get.find<ProfileController>(); // Get profile controller
//
//   // Format birthday from API (assuming format: "1998-01-01T00:00:00")
//   String _formatBirthday(String? birthday) {
//     if (birthday == null || birthday.isEmpty) return '';
//
//     try {
//       final date = DateTime.parse(birthday);
//       return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
//     } catch (e) {
//       return 'Invalid date';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         iconTheme: const IconThemeData(color: Colors.white),
//         backgroundColor: Colors.black,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: const Icon(Icons.arrow_back_ios, size: 20),
//         ),
//         title: Text(
//           'Basic info',
//           style: GoogleFonts.poppins(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Obx(() {
//         // Show loading state while API data is being fetched
//         if (_profileController.isLoading.value &&
//             _profileController.userProfile.value == null) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircularProgressIndicator(color: Color(0xff9457EB)),
//                 SizedBox(height: 16),
//                 Text(
//                   'Loading profile data...',
//                   style: GoogleFonts.poppins(color: Colors.white),
//                 ),
//               ],
//             ),
//           );
//         }
//
//         return Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               // Name row (from API)
//               _buildInfoRow(
//                 'Name',
//                 _profileController.userProfile.value?.displayName ?? 'Not set',
//                 () {
//                   PersistentNavBarNavigator.pushNewScreen(
//                     context,
//                     screen: NameEditScreen(),
//                     withNavBar: false,
//                   );
//                 },
//               ),
//               const SizedBox(height: 8),
//
//               // Birthday row (from API)
//               _buildInfoRow(
//                 'Birthday',
//                 _formatBirthday(_profileController.userProfile.value?.birthday),
//                 () {
//                   PersistentNavBarNavigator.pushNewScreen(
//                     context,
//                     screen: BirthdayScreen(),
//                     withNavBar: false,
//                   );
//                 },
//               ),
//               const SizedBox(height: 8),
//
//               // Pronouns row (from API)
//               _buildInfoRow(
//                 'Your Pronouns',
//                 _profileController.userProfile.value?.pronouns ?? 'Not set',
//                 () {
//                   PersistentNavBarNavigator.pushNewScreen(
//                     context,
//                     screen: PronounsScreen(),
//                     withNavBar: false,
//                   );
//                 },
//               ),
//               const SizedBox(height: 8),
//
//               // Location row (from API)
//               _buildInfoRow(
//                 'Location',
//                 _profileController.userProfile.value?.city?.isNotEmpty == true
//                     ? '${_profileController.userProfile.value!.city}, ${_profileController.userProfile.value!.countryCode}'
//                     : 'Not set',
//                 () {
//                   PersistentNavBarNavigator.pushNewScreen(
//                     context,
//                     screen: LocationsScreen(),
//                     withNavBar: false,
//                   );
//                 },
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   // Reusable info row
//   Widget _buildInfoRow(String title, String value, VoidCallback? onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white10,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               title,
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             Row(
//               children: [
//                 Text(
//                   value.isEmpty ? 'Not set' : value,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: value.isEmpty || value == 'Not set'
//                         ? Colors.grey[400]
//                         : Colors.grey,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 const Icon(
//                   Icons.arrow_forward_ios,
//                   color: Colors.grey,
//                   size: 16,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:chat_app/Screen/profile/component/basicinfo/locations_Screen.dart';
import 'package:chat_app/Screen/profile/component/basicinfo/pronouns_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../Controller/profile_controller.dart';
import 'birthday.dart';
import 'name_screen.dart';

class BasicInfoScreen extends StatelessWidget {
  const BasicInfoScreen({super.key});

  String _formatBirthday(String? birthday) {
    if (birthday == null || birthday.isEmpty) return 'Not set';

    try {
      final date = DateTime.parse(birthday);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return 'Invalid date';
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: Text(
          'Basic info',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (profileController.isLoading.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Color(0xff9457EB)),
                SizedBox(height: 16),
                Text(
                  'Loading profile data...',
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
              ],
            ),
          );
        }

        final userProfile = profileController.userProfile.value;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Name row - Data from API
              _buildInfoRow('Name', userProfile?.displayName ?? 'Not set', () {
                PersistentNavBarNavigator.pushNewScreen(
                  context,
                  screen: NameEditScreen(),
                  withNavBar: false,
                );
              }),
              const SizedBox(height: 8),

              // Birthday row - Data from API
              _buildInfoRow(
                'Birthday',
                _formatBirthday(userProfile?.birthday),
                () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: BirthdayScreen(),
                    withNavBar: false,
                  );
                },
              ),
              const SizedBox(height: 8),

              // Pronouns row - Data from API
              _buildInfoRow(
                'Your Pronouns',
                userProfile?.pronouns ?? 'Not set',
                () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: PronounsScreen(),
                    withNavBar: false,
                  );
                },
              ),
              const SizedBox(height: 8),

              // Location row - Data from API
              _buildInfoRow(
                'Location',
                userProfile?.city?.isNotEmpty == true
                    ? '${userProfile!.city}, ${userProfile.countryCode}'
                    : 'Not set',
                () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: LocationsScreen(),
                    withNavBar: false,
                  );
                },
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoRow(String title, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Text(
                  value.isEmpty || value == 'Not set' ? 'Not set' : value,
                  style: TextStyle(
                    fontSize: 14,
                    color: value.isEmpty || value == 'Not set'
                        ? Colors.grey[400]
                        : Colors.grey,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey,
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
