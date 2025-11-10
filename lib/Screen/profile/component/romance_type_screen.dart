// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../Controller/romance_controller.dart';
//
// class RomanceTypeScreen extends StatelessWidget {
//   RomanceTypeScreen({super.key});
//
//   final RomanceTypeController controller = Get.put(RomanceTypeController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         iconTheme: const IconThemeData(color: Colors.white),
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: const Icon(Icons.arrow_back_ios, size: 20),
//         ),
//         title: Text(
//           'Romance type',
//           style: GoogleFonts.poppins(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pop(context, controller.selectedRomanceType.value);
//               },
//               child: Text(
//                 'Save',
//                 style: GoogleFonts.poppins(
//                   color: const Color(0xff9457EB),
//                   fontSize: 15,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ),
//         ],
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           _buildOption('Monogamy'),
//           SizedBox(height: 8),
//
//           _buildOption('Polyamory'),
//           SizedBox(height: 8),
//           _buildOption('Prefer not to say'),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildOption(String option) {
//     final controller = Get.find<RomanceTypeController>();
//     return Obx(
//       () => Container(
//         decoration: BoxDecoration(
//           color: Colors.white10,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
//
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               option,
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//
//             Radio<String>(
//               value: option,
//               groupValue: controller.selectedRomanceType.value,
//               onChanged: (String? value) {
//                 controller.setRomanceType(value!);
//               },
//               activeColor: const Color(0xff9457EB),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/lookup_controller.dart';
import '../../../Controller/profile_controller.dart';
import '../../../Controller/romance_controller.dart';
import '../../../model/lookup_model.dart';

class RomanceTypeScreen extends StatelessWidget {
  RomanceTypeScreen({super.key});

  final RomanceTypeController controller = Get.put(RomanceTypeController());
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
          'Romance Type',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [Obx(() => _buildSaveButton())],
        centerTitle: true,
      ),
      body: _buildRomanceTypeList(),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          if (controller.selectedRomanceType.value == null) return;

          final success = await controller.updateRomanceType();

          if (success) {
            Get.back();
          }
        },
        child: Text(
          'Save',
          style: GoogleFonts.poppins(
            color: controller.selectedRomanceType.value != null
                ? const Color(0xff9457EB)
                : Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildRomanceTypeList() {
    return Obx(() {
      if (lookupController.romanceTypes.isEmpty) {
        return Center(
          child: Text(
            'Loading romance types...',
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
          ),
        );
      }

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...lookupController.romanceTypes.map(
            (romanceType) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: _buildRomanceOption(romanceType),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildRomanceOption(LookupItem romanceType) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          title: Text(
            romanceType.name,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Radio<int>(
            value: romanceType.id,
            groupValue: controller.selectedRomanceType.value?.id,
            onChanged: (value) {
              controller.setRomanceType(romanceType);
            },
            activeColor: const Color(0xff9457EB),
          ),
          onTap: () {
            controller.setRomanceType(romanceType);
          },
        ),
      ),
    );
  }
}
