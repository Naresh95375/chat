import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/lookup_controller.dart';
import '../../../Controller/profile_controller.dart';
import '../../../Controller/vibes_controller.dart';
import '../../../model/lookup_model.dart';

class VibesScreen extends StatelessWidget {
  final VibesController controller = Get.put(VibesController());
  final LookupController lookupController = Get.find<LookupController>();
  final ProfileController profileController = Get.find<ProfileController>();

  VibesScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Vibes',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [Obx(() => _buildSaveButton())],
      ),
      body: Column(
        children: [
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Obx(
                () => Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: controller.allVibes.map((vibe) {
                    final isSelected = controller.selectedVibes.contains(vibe);
                    return _buildVibeChip(vibe, isSelected);
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          if (controller.selectedVibes.isEmpty) return;

          final success = await controller.updateVibes();

          if (success) {
            // Simply navigate back without showing snackbar
            Get.back();
          }
        },
        child: Text(
          'Save',
          style: GoogleFonts.poppins(
            color: controller.selectedVibes.isNotEmpty
                ? const Color(0xff9457EB)
                : Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildVibeChip(LookupItem vibe, bool isSelected) {
    return GestureDetector(
      onTap: () => controller.toggleVibe(vibe),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey,
            width: 1.5,
          ),
        ),
        child: Text(
          vibe.name,
          style: GoogleFonts.inter(
            color: isSelected ? Colors.black : Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
