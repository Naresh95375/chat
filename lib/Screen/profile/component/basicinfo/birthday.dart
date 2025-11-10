import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Controller/profile_controller.dart';

class BirthdayScreen extends StatelessWidget {
  const BirthdayScreen({super.key});

  void _showCupertinoPicker(
    BuildContext context,
    DateTime selectedDate,
    Function(DateTime) onDateChanged,
  ) {
    showCupertinoModalPopup(
      context: context,
      builder: (_) {
        return CupertinoTheme(
          data: const CupertinoThemeData(brightness: Brightness.dark),
          child: Container(
            height: 250,
            color: Colors.black,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  color: const Color(0xff1C1C1E),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minSize: 0,
                        color: Colors.transparent,
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.poppins(
                            color: Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minSize: 0,
                        color: Colors.transparent,
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Done',
                          style: GoogleFonts.poppins(
                            color: const Color(0xff9457EB),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CupertinoTheme(
                    data: const CupertinoThemeData(
                      brightness: Brightness.dark,
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: selectedDate,
                      minimumYear: 1900,
                      maximumDate: DateTime.now(),
                      onDateTimeChanged: onDateChanged,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _saveBirthday(
    DateTime selectedDate,
    ProfileController profileController,
  ) async {
    final birthdayString =
        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";

    print('📤 Saving birthday: $birthdayString');

    try {
      // Use the correct method name from your ProfileController
      await profileController.updateBirthday(birthdayString);
      Get.back();
    } catch (e) {
      print('❌ Failed to save birthday: $e');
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
          'Birthday',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final userProfile = profileController.userProfile.value;
              DateTime selectedDate = DateTime.now().subtract(
                const Duration(days: 365 * 18),
              );

              // Initialize with current birthday from API
              if (userProfile?.birthday != null &&
                  userProfile!.birthday!.isNotEmpty) {
                try {
                  selectedDate = DateTime.parse(userProfile.birthday!);
                } catch (e) {
                  print('Error parsing birthday: $e');
                }
              }

              return GestureDetector(
                onTap: () =>
                    _showCupertinoPicker(context, selectedDate, (newDate) {
                      // Save immediately when date changes
                      _saveBirthday(newDate, profileController);
                    }),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${selectedDate.day.toString().padLeft(2, '0')}/${selectedDate.month.toString().padLeft(2, '0')}/${selectedDate.year}',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const Icon(
                        CupertinoIcons.calendar,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
