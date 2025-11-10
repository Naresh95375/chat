import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/looking_controller.dart';
import '../../../Controller/lookup_controller.dart';
import '../../../Controller/profile_controller.dart';
import '../../../model/lookup_model.dart';

class LookingScreen extends StatelessWidget {
  LookingScreen({super.key});

  final LookingController controller = Get.put(LookingController());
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
          'Looking for',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [Obx(() => _buildSaveButton())],
        centerTitle: true,
      ),
      body: _buildLookingList(),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          if (controller.selectedLooking.value == null) return;

          final success = await controller.updateLooking();

          if (success) {
            // Simply navigate back without showing snackbar
            Get.back();
          }
        },
        child: Text(
          'Save',
          style: GoogleFonts.poppins(
            color: controller.selectedLooking.value != null
                ? const Color(0xff9457EB)
                : Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildLookingList() {
    return Obx(() {
      if (lookupController.lookingForOptions.isEmpty) {
        return Center(
          child: Text(
            'Loading options...',
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
          ),
        );
      }

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...lookupController.lookingForOptions.map(
            (lookingFor) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: _buildLookingOption(lookingFor),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildLookingOption(LookupItem lookingFor) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          title: Text(
            lookingFor.name,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Radio<int>(
            value: lookingFor.id,
            groupValue: controller.selectedLooking.value?.id,
            onChanged: (value) {
              controller.setLookingType(lookingFor);
            },
            activeColor: const Color(0xff9457EB),
          ),
          onTap: () {
            controller.setLookingType(lookingFor);
          },
        ),
      ),
    );
  }
}
