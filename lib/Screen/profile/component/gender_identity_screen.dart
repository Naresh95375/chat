//   import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// port '../../../Controller/gender_controller.dart';
//
//   class GenderIdentityScreen extends StatelessWidget {
//     GenderIdentityScreen({super.key});
//
//     final GenderIdentityController controller = Get.put(
//       GenderIdentityController(),
//     );
//
//     @override
//     Widget build(BuildContext context) {
//       return Scaffold(
//         backgroundColor: Colors.black,
//         appBar: AppBar(
//           backgroundColor: Colors.black,
//           iconTheme: const IconThemeData(color: Colors.white),
//           elevation: 0,
//           leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: const Icon(Icons.arrow_back_ios, size: 20),
//           ),
//           title: Text(
//             'Gender Identity',
//             style: GoogleFonts.poppins(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           actions: [
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: GestureDetector(
//                 onTap: () {
//                   // Save logic here
//                   Navigator.pop(context, controller.selectedGender.value);
//                 },
//                 child: Text(
//                   'Save',
//                   style: GoogleFonts.poppins(
//                     color: const Color(0xff9457EB),
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//           centerTitle: true,
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16.0,
//                   vertical: 8.0,
//                 ),
//                 child: Text(
//                   'Woman',
//                   style: GoogleFonts.poppins(
//                     color: Colors.grey,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 8),
//
//               _buildOption('Cis Man'),
//               SizedBox(height: 8),
//               _buildOption('Trans Man'),
//               SizedBox(height: 8),
//               _buildOption('Intersex'),
//             ],
//           ),
//         ),
//       );
//     }
//
//     Widget _buildOption(String option) {
//       final controller = Get.find<GenderIdentityController>();
//       return Obx(
//         () => Container(
//           decoration: BoxDecoration(
//             color: Colors.white10,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 option,
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               Radio<String>(
//                 value: option,
//                 groupValue: controller.selectedGender.value,
//                 onChanged: (String? value) {
//                   controller.setGender(value!);
//                 },
//                 activeColor: const Color(0xff9457EB),
//               ),
//             ],
//           ),
//         ),
//       );
//     }
//   }
//
//
// lib/view/gender_identity_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/lookup_controller.dart';
import '../../../Controller/profile_controller.dart';
import '../../../model/lookup_model.dart';

class GenderIdentityScreen extends StatelessWidget {
  GenderIdentityScreen({super.key});

  final LookupController lookupController = Get.find<LookupController>();
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: Text(
          'Gender Identity',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(
              () => GestureDetector(
                onTap: () async {
                  final selectedGender =
                      profileController.userProfile.value?.genderIdentityId;
                  if (selectedGender == null || selectedGender == 0) return;

                  final success = await profileController.updateGenderIdentity(
                    selectedGender,
                  );
                  if (success) {
                    Get.back();
                  }
                },
                child: Text(
                  'Save',
                  style: GoogleFonts.poppins(
                    color:
                        profileController.userProfile.value?.genderIdentityId !=
                                null &&
                            profileController
                                    .userProfile
                                    .value!
                                    .genderIdentityId !=
                                0
                        ? const Color(0xff9457EB)
                        : Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
        centerTitle: true,
      ),
      body: Obx(() {
        if (lookupController.genderIdentities.isEmpty) {
          return Center(
            child: Text(
              'No gender options available',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              ...lookupController.genderIdentities
                  .map(
                    (gender) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: _buildGenderOption(gender),
                    ),
                  )
                  .toList(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildGenderOption(LookupItem gender) {
    return Obx(() {
      final currentGenderId =
          profileController.userProfile.value?.genderIdentityId;
      final isSelected = currentGenderId == gender.id;

      return Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          title: Text(
            gender.name,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Radio<int>(
            value: gender.id,
            groupValue: currentGenderId,
            onChanged: (value) async {
              if (value != null) {
                final success = await profileController.updateGenderIdentity(
                  value,
                );
                if (success) {
                  Get.back();
                }
              }
            },
            activeColor: const Color(0xff9457EB),
          ),
          onTap: () async {
            final success = await profileController.updateGenderIdentity(
              gender.id,
            );
            if (success) {
              Get.back();
            }
          },
        ),
      );
    });
  }
}
