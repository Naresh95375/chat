import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Controller/profile_controller.dart';

class PronounsScreen extends StatelessWidget {
  const PronounsScreen({super.key});

  Future<void> _savePronouns(
    String pronouns,
    ProfileController profileController,
  ) async {
    if (pronouns.isEmpty) {
      return;
    }

    try {
      // Use the correct method name from your ProfileController
      await profileController.updatePronouns(pronouns);
      Get.back();
    } catch (e) {
      print('Failed to save pronouns: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    // Common pronouns options
    final List<String> pronounsOptions = [
      'he/him',
      'she/her',
      'they/them',
      'he/they',
      'she/they',
      'any pronouns',
      'ask me',
    ];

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
          'Your Pronouns',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final currentPronouns =
            profileController.userProfile.value?.pronouns ?? '';

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: pronounsOptions.map((option) {
              return Column(
                children: [
                  _buildOption(
                    option,
                    currentPronouns,
                    (value) => _savePronouns(value, profileController),
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }).toList(),
          ),
        );
      }),
    );
  }

  Widget _buildOption(
    String option,
    String selectedValue,
    Function(String) onSelected,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(10),
      ),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              option,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Radio<String>(
            value: option,
            groupValue: selectedValue,
            onChanged: (String? value) {
              if (value != null) {
                onSelected(value);
              }
            },
            activeColor: const Color(0xff9457EB),
          ),
        ],
      ),
    );
  }
}
