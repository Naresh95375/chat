// lib/view/screens/interests_screen.dart
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../controller/interests_controller.dart';
import '../../../controller/profile_controller.dart';
import '../../../model/interests_model.dart';

class InterestsScreen extends StatelessWidget {
  final InterestController controller = Get.put(InterestController());
  final ProfileController profileController = Get.find<ProfileController>();

  InterestsScreen({super.key}) {
    // Load user interests when screen is created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadUserInterests();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Interests',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () async {
                if (controller.selectedInterests.isNotEmpty) {
                  final success = await controller.updateInterests();
                  if (success) {
                    // Update profile controller with new interests
                    await profileController.updateUserInterests(
                      controller.selectedInterests.toList(),
                    );
                    Get.back();
                  }
                } else {
                  Fluttertoast.showToast(
                    msg: "Please select at least one interest",
                  );
                }
              },
              child: Obx(() {
                return Text(
                  'Save',
                  style: GoogleFonts.poppins(
                    color: controller.selectedInterests.isNotEmpty
                        ? const Color(0xff9457EB)
                        : Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoading.value && controller.interestCategories.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xff9457EB)),
        );
      }

      if (controller.errorMessage.value.isNotEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Error loading interests',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => controller.loadInterestData(),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          // Instructions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Choose up to ${InterestController.maxInterests} interests for your profile.',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          const SizedBox(height: 16),
          // Selected interests count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${controller.selectedInterests.length}/${InterestController.maxInterests} selected',
                  style: const TextStyle(
                    color: Color(0xff9457EB),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (controller.selectedInterests.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      controller.clearSelections();
                    },
                    child: Text(
                      'Clear all',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Expandable categories list
          Expanded(child: _buildExpandableCategoriesList()),
        ],
      );
    });
  }

  Widget _buildExpandableCategoriesList() {
    return Obx(() {
      if (controller.interestCategories.isEmpty) {
        return const Center(
          child: Text(
            'No interest categories available',
            style: TextStyle(color: Colors.grey),
          ),
        );
      }

      return ListView.builder(
        itemCount: controller.interestCategories.length,
        itemBuilder: (context, index) {
          final InterestCategory category =
              controller.interestCategories[index];
          return _buildExpandableCategory(category);
        },
      );
    });
  }

  Widget _buildExpandableCategory(InterestCategory category) {
    return Obx(() {
      final isExpanded = controller.expandedItems[category.name] ?? false;

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              // Header
              GestureDetector(
                onTap: () => controller.toggleDropdown(category.name),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        category.name,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              // Expandable content
              if (isExpanded) ...[
                const Divider(color: Colors.white30, height: 1),
                ..._buildInterestList(category.id),
              ],
            ],
          ),
        ),
      );
    });
  }

  List<Widget> _buildInterestList(int categoryId) {
    final List<Interest> interests = controller.getInterestsForCategory(
      categoryId,
    );

    if (interests.isEmpty) {
      return [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'No interests available in this category',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ];
    }

    return interests
        .map((Interest interest) => _buildInterestItem(interest))
        .toList();
  }

  Widget _buildInterestItem(Interest interest) {
    return Obx(() {
      final isSelected = controller.isInterestSelected(interest);
      final limitReached = !isSelected && !controller.canSelectMore;

      return InkWell(
        onTap: () {
          if (limitReached) {
            _showLimitReachedToast();
          } else {
            controller.toggleInterest(interest);
          }
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              // Checkbox
              Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF9457EB)
                        : const Color(0xFF666666),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(4),
                  color: isSelected
                      ? const Color(0xFF9457EB)
                      : Colors.transparent,
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
              // Interest Text
              Expanded(
                child: Text(
                  interest.name,
                  style: TextStyle(
                    color: limitReached ? Colors.grey : Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  void _showLimitReachedToast() {
    Fluttertoast.showToast(
      msg: "Maximum ${InterestController.maxInterests} interests allowed",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }
}
