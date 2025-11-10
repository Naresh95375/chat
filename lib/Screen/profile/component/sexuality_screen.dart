import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/lookup_controller.dart';
import '../../../Controller/profile_controller.dart';
import '../../../Controller/sexuality_controller.dart';
import '../../../model/lookup_model.dart';

class SexualityScreen extends StatelessWidget {
  SexualityScreen({super.key});

  final SexualityController controller = Get.put(SexualityController());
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
          'Sexuality',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [Obx(() => _buildSaveButton())],
        centerTitle: true,
      ),
      body: _buildSexualityList(),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          if (controller.selectedSexualityType.value == null) return;

          final success = await controller.updateSexuality();

          if (success) {
            // Simply navigate back without showing snackbar
            Get.back();
          }
        },
        child: Text(
          'Save',
          style: GoogleFonts.poppins(
            color: controller.selectedSexualityType.value != null
                ? const Color(0xff9457EB)
                : Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildSexualityList() {
    return Obx(() {
      if (lookupController.sexualities.isEmpty) {
        return Center(
          child: Text(
            'Loading sexualities...',
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
          ),
        );
      }

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...lookupController.sexualities.map(
            (sexuality) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: _buildSexualityOption(sexuality),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSexualityOption(LookupItem sexuality) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          title: Text(
            sexuality.name,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Radio<int>(
            value: sexuality.id,
            groupValue: controller.selectedSexualityType.value?.id,
            onChanged: (value) {
              controller.setSexualityType(sexuality);
            },
            activeColor: const Color(0xff9457EB),
          ),
          onTap: () {
            controller.setSexualityType(sexuality);
          },
        ),
      ),
    );
  }
}
