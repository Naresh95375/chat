import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/filter_controller.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FilterController controller = Get.put(FilterController());

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Filters',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          // 🔹 Switch in AppBar
          Obx(
            () => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: [
                  Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      value: controller.isDarkMode.value,
                      onChanged: (value) {
                        controller.toggleDarkMode(value);
                      },
                      activeColor: const Color(0xff9457EB),
                      activeTrackColor: const Color(
                        0xff9457EB,
                      ).withOpacity(0.5),
                      inactiveThumbColor: Colors.grey,
                      inactiveTrackColor: Colors.grey.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Obx(
        () => Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Favorite Options
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFavoriteRadioOption(
                          controller,
                          'Online',
                          'online',
                        ),
                        _buildFavoriteRadioOption(
                          controller,
                          'Right Now',
                          'right_now',
                        ),
                      ],
                    ),
                  ),

                  _buildPhotosSection(controller),

                  const SizedBox(height: 24),

                  // 🔹 Age Section
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Row(
                      children: [
                        Obx(
                          () => GestureDetector(
                            onTap: () {
                              controller.toggleAgeFilter(
                                !controller.isAgeFilterEnabled.value,
                              );
                            },
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: controller.isAgeFilterEnabled.value
                                      ? controller
                                                .isDarkMode
                                                .value // 🔹 CHECK SWITCH STATE
                                            ? const Color(
                                                0xff9457EB,
                                              ) // 🔹 PURPLE when switch ON
                                            : Colors
                                                  .grey // 🔹 GREY when switch OFF
                                      : (controller.isDarkMode.value
                                            ? Colors.white54
                                            : Colors.grey),
                                  width: 2,
                                ),
                                color: controller.isAgeFilterEnabled.value
                                    ? controller
                                              .isDarkMode
                                              .value // 🔹 CHECK SWITCH STATE
                                          ? const Color(
                                              0xff9457EB,
                                            ) // 🔹 PURPLE fill when switch ON
                                          : Colors
                                                .grey // 🔹 GREY fill when switch OFF
                                    : Colors.transparent,
                              ),
                              child: controller.isAgeFilterEnabled.value
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 14,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Age',
                          style: GoogleFonts.poppins(
                            color: controller.isDarkMode.value
                                ? Colors.white
                                : Colors.grey,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Obx(
                          () => Text(
                            controller.isAgeFilterEnabled.value
                                ? 'Age: ${controller.getAgeRangeText()}'
                                : '18 years & over',
                            style: GoogleFonts.poppins(
                              color: controller.isDarkMode.value
                                  ? Colors.grey
                                  : Colors.grey.shade600,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Age Range Slider
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Obx(
                          () => RangeSlider(
                            values: controller.ageRange.value,
                            min: 18,
                            max: 78,
                            divisions: 60,
                            labels: RangeLabels(
                              '${controller.ageRange.value.start.round()}',
                              '${controller.ageRange.value.end.round()}',
                            ),
                            activeColor: const Color(0xff9457EB),
                            inactiveColor: controller.isDarkMode.value
                                ? Colors.white24
                                : Colors.grey.shade300,
                            onChanged: controller.setAgeRange,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          'Drag both ends to adjust range',
                          style: GoogleFonts.poppins(
                            color: controller.isDarkMode.value
                                ? Colors.grey
                                : Colors.grey.shade600,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // 🔹 More Filters Section
                  _buildMoreFiltersSection(context, controller),

                  const SizedBox(height: 100),
                ],
              ),
            ),

            // 🔹 Fixed Apply Button
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: _buildApplyButton(controller.applyFilters),
            ),
          ],
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _buildSectionTitle(String title) {
    final FilterController controller = Get.find<FilterController>();

    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          color: controller.isDarkMode.value ? Colors.white : Colors.grey,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPhotosSection(FilterController controller) {
    final List<Map<String, dynamic>> photoOptions = [
      {'title': 'Has photos', 'value': 'has_photos', 'icon': Icons.camera_alt},
      {'title': 'Has face pics', 'value': 'has_face_pics', 'icon': Icons.face},
      {'title': 'Has album', 'value': 'has_albums', 'icon': Icons.photo_album},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(
            children: [
              Obx(() {
                bool anySelected = controller.selectedPhotos.isNotEmpty;
                return GestureDetector(
                  onTap: () {
                    if (anySelected) {
                      controller.selectedPhotos.clear();
                    } else {
                      controller.selectedPhotos.addAll([
                        'has_photos',
                        'has_face_pics',
                        'has_albums',
                      ]);
                    }
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: anySelected
                                ? controller.isDarkMode.value
                                      ? const Color(0xff9457EB)
                                      : Colors.grey
                                : (controller.isDarkMode.value
                                      ? Colors.white54
                                      : Colors.grey),
                            width: 2,
                          ),
                          color: anySelected
                              ? controller.isDarkMode.value
                                    ? const Color(0xff9457EB)
                                    : Colors.grey
                              : Colors.transparent,
                        ),
                        child: anySelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 14,
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Photos',
                        style: GoogleFonts.poppins(
                          color: controller.isDarkMode.value
                              ? Colors.white
                              : Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Photo Options
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: photoOptions.map((option) {
              return Obx(() {
                final isSelected = controller.selectedPhotos.contains(
                  option['value'],
                );
                return GestureDetector(
                  onTap: () =>
                      controller.togglePhoto(option['value']!, !isSelected),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white
                          : controller.isDarkMode.value
                          ? Colors.white12.withOpacity(0.15)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          option['icon'],
                          color: isSelected
                              ? Colors.black
                              : controller.isDarkMode.value
                              ? Colors.white70
                              : Colors.grey.shade600,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          option['title']!,
                          style: GoogleFonts.poppins(
                            color: isSelected
                                ? Colors.black
                                : controller.isDarkMode.value
                                ? Colors.white70
                                : Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              });
            }).toList(),
          ),
        ),
      ],
    );
  }

  // 🔹 More Filters Section - UPDATED: Without ListTile
  Widget _buildMoreFiltersSection(
    BuildContext context,
    FilterController controller,
  ) {
    // Birthday removed from the list
    final List<Map<String, String>> moreFilters = [
      {'title': 'Gender Identity', 'type': 'gender'},
      {'title': 'Romance type', 'type': 'romance'},
      {'title': 'Height', 'type': 'height'},
      {'title': 'Weight', 'type': 'weight'},
      {'title': 'Sexuality', 'type': 'sexuality'},
      {'title': 'Vibes', 'type': 'vibes'},
      {'title': 'Looking For', 'type': 'looking_for'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('More Filters'),
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Column(
            children: moreFilters.map((filter) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12, width: 1),
                ),
                child: Obx(
                  () => InkWell(
                    onTap: () {
                      // If already selected, only unselect it (no bottom sheet)
                      if (controller.selectedMoreFilter.value ==
                          filter['title']!) {
                        controller.setSelectedMoreFilter('');
                      } else {
                        // If not selected, select it and open bottom sheet
                        controller.setSelectedMoreFilter(filter['title']!);
                        _showFilterBottomSheet(
                          context,
                          controller,
                          filter['type']!,
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 12,
                        right: 16,
                        top: 12,
                        bottom: 12,
                      ),
                      child: Row(
                        children: [
                          // Custom Radio Button
                          _buildCustomRadio(
                            isSelected:
                                controller.selectedMoreFilter.value ==
                                filter['title'],
                            onTap: () {
                              // If already selected, only unselect it (no bottom sheet)
                              if (controller.selectedMoreFilter.value ==
                                  filter['title']!) {
                                controller.setSelectedMoreFilter('');
                              } else {
                                // If not selected, select it and open bottom sheet
                                controller.setSelectedMoreFilter(
                                  filter['title']!,
                                );
                                _showFilterBottomSheet(
                                  context,
                                  controller,
                                  filter['type']!,
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 12),

                          // Title and Subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  filter['title']!,
                                  style: GoogleFonts.poppins(
                                    color: controller.isDarkMode.value
                                        ? Colors.white
                                        : Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),

                                // Selected values (centered)
                                _buildSelectedValuesSubtitle(
                                  controller,
                                  filter['type']!,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Updated subtitle widget with centered text
  Widget _buildSelectedValuesSubtitle(
    FilterController controller,
    String filterType,
  ) {
    String selectedValues = _getSelectedValuesText(controller, filterType);

    // Return empty container if no values selected
    if (selectedValues.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      child: Text(
        selectedValues,
        textAlign: TextAlign.start,
        style: GoogleFonts.poppins(
          color: const Color(0xff9457EB),
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  // Helper method to get selected values text
  String _getSelectedValuesText(
    FilterController controller,
    String filterType,
  ) {
    switch (filterType) {
      case 'gender':
        return controller.selectedGenders.isEmpty
            ? ''
            : controller.selectedGenders.join(', ');
      case 'romance':
        return controller.selectedRomanceTypes.isEmpty
            ? ''
            : controller.selectedRomanceTypes.join(', ');
      case 'height':
        return controller.getHeightRangeText();
      case 'weight':
        return controller.getWeightRangeText();
      case 'sexuality':
        return controller.selectedSexualities.isEmpty
            ? ''
            : controller.selectedSexualities.join(',');
      case 'vibes':
        return controller.selectedVibes.isEmpty
            ? ''
            : controller.selectedVibes.join(', ');
      case 'looking_for':
        return controller.selectedLookingFor.isEmpty
            ? ''
            : controller.selectedLookingFor.join(', ');
      default:
        return '';
    }
  }

  // Custom Radio Button Widget
  Widget _buildCustomRadio({
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final FilterController controller = Get.find<FilterController>();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? controller
                          .isDarkMode
                          .value // 🔹 CHECK SWITCH STATE
                      ? const Color(0xff9457EB) // 🔹 PURPLE when switch ON
                      : Colors
                            .grey // 🔹 GREY when switch OFF
                : (controller.isDarkMode.value ? Colors.white54 : Colors.grey),
            width: 2,
          ),
          color: isSelected
              ? controller
                        .isDarkMode
                        .value // 🔹 CHECK SWITCH STATE
                    ? const Color(0xff9457EB) // 🔹 PURPLE fill when switch ON
                    : Colors
                          .grey // 🔹 GREY fill when switch OFF
              : Colors.transparent,
        ),
        child: isSelected
            ? const Icon(Icons.check, size: 12, color: Colors.white)
            : null,
      ),
    );
  }

  Widget _buildFavoriteRadioOption(
    FilterController controller,
    String title,
    String value,
  ) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          if (controller.selectedFavorite.value == value) {
            controller.setFavorite('');
          } else {
            controller.setFavorite(value);
          }
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: controller.selectedFavorite.value == value
                ? const Color(0xff9457EB).withOpacity(0.15)
                : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: controller.selectedFavorite.value == value
                  ? const Color(0xff9457EB).withOpacity(0.15)
                  : Colors.white.withOpacity(0.1),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: controller.selectedFavorite.value == value
                        ? controller
                                  .isDarkMode
                                  .value // 🔹 CHECK SWITCH STATE
                              ? const Color(
                                  0xff9457EB,
                                ) // 🔹 PURPLE when switch ON
                              : Colors
                                    .grey // 🔹 GREY when switch OFF
                        : (controller.isDarkMode.value
                              ? Colors.white54
                              : Colors.grey),
                    width: 2,
                  ),
                  color: controller.selectedFavorite.value == value
                      ? controller
                                .isDarkMode
                                .value // 🔹 CHECK SWITCH STATE
                            ? const Color(
                                0xff9457EB,
                              ) // 🔹 PURPLE fill when switch ON
                            : Colors
                                  .grey // 🔹 GREY fill when switch OFF
                      : Colors.transparent,
                ),
                child: controller.selectedFavorite.value == value
                    ? const Icon(Icons.check, color: Colors.white, size: 14)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: controller.isDarkMode.value
                        ? Colors.white
                        : Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Main Apply Button
  Widget _buildApplyButton(VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff9457EB),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 4,
          shadowColor: const Color(0xff9457EB).withOpacity(0.5),
        ),
        child: Text(
          'Apply Filters',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // 🔹 Bottom Sheet Apply Button
  Widget _buildBottomSheetApplyButton(VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff9457EB),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 4,
          shadowColor: const Color(0xff9457EB).withOpacity(0.5),
        ),
        child: Text(
          'Apply',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // 🔹 Main Filter Bottom Sheet Handler
  void _showFilterBottomSheet(
    BuildContext context,
    FilterController controller,
    String filterType,
  ) {
    switch (filterType) {
      case 'gender':
        _showGenderBottomSheet(context, controller);
        break;
      case 'romance':
        _showRomanceBottomSheet(context, controller);
        break;
      case 'height':
        _showHeightBottomSheet(context, controller);
        break;
      case 'weight':
        _showWeightBottomSheet(context, controller);
        break;
      case 'sexuality':
        _showSexualityBottomSheet(context, controller);
        break;
      case 'vibes':
        _showVibesBottomSheet(context, controller);
        break;
      case 'looking_for':
        _showLookingForBottomSheet(context, controller);
        break;
    }
  }

  // 🔹 Gender Bottom Sheet
  void _showGenderBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<Map<String, dynamic>> genderOptions = [
      {
        'title': 'Male',
        'value': 'male',
        'icon': Icons.male,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Sky Blue
      },
      {
        'title': 'Female',
        'value': 'female',
        'icon': Icons.female,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Pink
      },
      {
        'title': 'Non-Binary',
        'value': 'non_binary',
        'icon': Icons.transgender,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Purple
      },
      {
        'title': 'Transgender',
        'value': 'transgender',
        'icon': Icons.face,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Turquoise
      },
      {
        'title': 'Genderqueer',
        'value': 'genderqueer',
        'icon': Icons.person_outline,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Orange
      },
    ];
    _showCustomBottomSheet(
      context: context,
      title: 'Gender Identity',
      options: genderOptions,
      selectedValues: controller.selectedGenders,
      onToggle: (value, isSelected) =>
          controller.toggleGender(value, isSelected),
    );
  }

  // 🔹 Romance Type Bottom Sheet
  void _showRomanceBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<Map<String, dynamic>> romanceOptions = [
      {
        'title': 'Romantic',
        'value': 'romantic',
        'icon': Icons.favorite,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Red
      },
      {
        'title': 'Casual',
        'value': 'casual',
        'icon': Icons.casino,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Peach
      },
      {
        'title': 'Long-term',
        'value': 'long_term',
        'icon': Icons.timelapse,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Green
      },
      {
        'title': 'Friendship',
        'value': 'friendship',
        'icon': Icons.people,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15),
      },
      {
        'title': 'Open to explore',
        'value': 'explore',
        'icon': Icons.explore,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Lavender
      },
    ];

    _showCustomBottomSheet(
      context: context,
      title: 'Romance Type',
      description: 'What type of relationship are you looking for?',
      options: romanceOptions,
      selectedValues: controller.selectedRomanceTypes,
      onToggle: (value, isSelected) =>
          controller.toggleRomanceType(value, isSelected),
    );
  }

  // 🔹 Sexuality Bottom Sheet
  void _showSexualityBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<Map<String, dynamic>> sexualityOptions = [
      {
        'title': 'Straight',
        'value': 'straight',
        'icon': Icons.people,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Blue
      },
      {
        'title': 'Gay',
        'value': 'gay',
        'icon': Icons.male,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Purple
      },
      {
        'title': 'Lesbian',
        'value': 'lesbian',
        'icon': Icons.female,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Pink
      },
      {
        'title': 'Bisexual',
        'value': 'bisexual',
        'icon': Icons.transgender,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Lavender
      },
      {
        'title': 'Pansexual',
        'value': 'pansexual',
        'icon': Icons.all_inclusive,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Yellow
      },
      {
        'title': 'Asexual',
        'value': 'asexual',
        'icon': Icons.do_not_disturb,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Grey
      },
      {
        'title': 'Queer',
        'value': 'queer',
        'icon': Icons.people,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Teal
      },
      {
        'title': 'Questioning',
        'value': 'questioning',
        'icon': Icons.help_outline,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Grey
      },
    ];

    _showCustomBottomSheet(
      context: context,
      title: 'Sexuality',
      description: 'Select sexual orientations you are open to',
      options: sexualityOptions,
      selectedValues: controller.selectedSexualities,
      onToggle: (value, isSelected) =>
          controller.toggleSexuality(value, isSelected),
    );
  }

  // 🔹 Vibes Bottom Sheet
  void _showVibesBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<Map<String, dynamic>> vibeOptions = [
      {
        'title': 'Adventurous',
        'value': 'adventurous',
        'icon': Icons.landscape,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Green
      },
      {
        'title': 'Creative',
        'value': 'creative',
        'icon': Icons.brush,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Lavender
      },
      {
        'title': 'Intellectual',
        'value': 'intellectual',
        'icon': Icons.school,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Blue
      },
      {
        'title': 'Spiritual',
        'value': 'spiritual',
        'icon': Icons.self_improvement,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Turquoise
      },
      {
        'title': 'Funny',
        'value': 'funny',
        'icon': Icons.emoji_emotions,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Orange
      },
      {
        'title': 'Ambitious',
        'value': 'ambitious',
        'icon': Icons.trending_up,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Light Red
      },
      {
        'title': 'Chill',
        'value': 'chill',
        'icon': Icons.beach_access,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Light Alice Blue
      },
      {
        'title': 'Romantic',
        'value': 'romantic',
        'icon': Icons.favorite,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Light Misty Rose
      },
    ];

    _showCustomBottomSheet(
      context: context,
      title: 'Vibes & Personality',
      description: 'Select the vibes you connect with',
      options: vibeOptions,
      selectedValues: controller.selectedVibes,
      onToggle: (value, isSelected) => controller.toggleVibe(value, isSelected),
    );
  }

  // 🔹 Looking For Bottom Sheet
  void _showLookingForBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<Map<String, dynamic>> lookingForOptions = [
      {
        'title': 'Relationship',
        'value': 'relationship',
        'icon': Icons.favorite,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Love red
      },
      {
        'title': 'Dating',
        'value': 'dating',
        'icon': Icons.people,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Dating pink
      },
      {
        'title': 'Friendship',
        'value': 'friendship',
        'icon': Icons.group,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Friendship blue
      },
      {
        'title': 'Casual',
        'value': 'casual',
        'icon': Icons.casino,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Casual orange
      },
      {
        'title': 'Networking',
        'value': 'networking',
        'icon': Icons.business_center,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Professional blue
      },
      {
        'title': 'Travel Buddy',
        'value': 'travel_buddy',
        'icon': Icons.flight,
        'color': Color(0xFFF59E0B),
        'bgcolor': Color(0xFFF59E0B).withOpacity(0.15), // Adventure green
      },
      {
        'title': 'Activity Partner',
        'value': 'activity_partner',
        'icon': Icons.sports_basketball,
        'color': Color(0xFF10B981),
        'bgcolor': Color(0xFF10B981).withOpacity(0.15), // Active gold
      },
      {
        'title': 'Open to anything',
        'value': 'anything',
        'icon': Icons.all_inclusive,
        'color': Color(0xFF6366F1),
        'bgcolor': Color(0xFF6366F1).withOpacity(0.15), // Open purple
      },
    ];

    _showCustomBottomSheet(
      context: context,
      title: 'Looking For',
      description: 'What are you looking for on this app?',
      options: lookingForOptions,
      selectedValues: controller.selectedLookingFor,
      onToggle: (value, isSelected) =>
          controller.toggleLookingFor(value, isSelected),
    );
  }

  // 🔹 Height Bottom Sheet with Cupertino Picker
  void _showHeightBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<int> heightOptions = [
      48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, // 4'0" to 5'0"
      61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, // 5'1" to 6'0"
      73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, // 6'1" to 7'0"
    ];

    // Temporary variables for selection
    int? tempMinHeight = controller.minHeight.value;
    int? tempMaxHeight = controller.maxHeight.value;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            tempMinHeight = null;
                            tempMaxHeight = null;
                          });
                        },
                        child: Text(
                          'Clear',
                          style: GoogleFonts.poppins(
                            color: Color(0xff9457EB),
                            fontSize: 16,
                          ),
                        ),
                      ),
                      SizedBox(width: 60),
                      Text(
                        'Height',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Two Cupertino Pickers for Min and Max Height
                  Row(
                    children: [
                      // Minimum Height Picker
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Min Height',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(
                              height: 200,
                              child: CupertinoPicker(
                                itemExtent: 40,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    tempMinHeight = heightOptions[index];
                                  });
                                },
                                children: heightOptions.map((heightInches) {
                                  return Center(
                                    child: Text(
                                      _formatHeight(heightInches.toDouble()),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Maximum Height Picker
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Max Height',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(
                              height: 200,
                              child: CupertinoPicker(
                                itemExtent: 40,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    tempMaxHeight = heightOptions[index];
                                  });
                                },
                                children: heightOptions.map((heightInches) {
                                  return Center(
                                    child: Text(
                                      _formatHeight(heightInches.toDouble()),
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  _buildBottomSheetApplyButton(() {
                    controller.setMinHeight(tempMinHeight);
                    controller.setMaxHeight(tempMaxHeight);
                    Navigator.pop(context);
                  }),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // 🔹 Weight Bottom Sheet with Cupertino Picker
  void _showWeightBottomSheet(
    BuildContext context,
    FilterController controller,
  ) {
    final List<int> weightOptions = [
      90,
      95,
      100,
      105,
      110,
      115,
      120,
      125,
      130,
      135,
      140,
      145,
      150,
      155,
      160,
      165,
      170,
      175,
      180,
      185,
      190,
      195,
      200,
    ];

    // Temporary variables for selection
    int? tempMinWeight = controller.minWeight.value;
    int? tempMaxWeight = controller.maxWeight.value;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            tempMinWeight = null;
                            tempMaxWeight = null;
                          });
                        },
                        child: Text(
                          'Clear',
                          style: GoogleFonts.poppins(
                            color: Color(0xff9457EB),
                            fontSize: 16,
                          ),
                        ),
                      ),
                      SizedBox(width: 60),
                      Text(
                        'Weight',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Two Cupertino Pickers for Min and Max Weight
                  Row(
                    children: [
                      // Minimum Weight Picker
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Min Weight',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(
                              height: 200,
                              child: CupertinoPicker(
                                itemExtent: 40,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    tempMinWeight = weightOptions[index];
                                  });
                                },
                                children: weightOptions.map((weight) {
                                  return Center(
                                    child: Text(
                                      '$weight lb',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Maximum Weight Picker
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Max Weight',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(
                              height: 200,
                              child: CupertinoPicker(
                                itemExtent: 40,
                                onSelectedItemChanged: (index) {
                                  setState(() {
                                    tempMaxWeight = weightOptions[index];
                                  });
                                },
                                children: weightOptions.map((weight) {
                                  return Center(
                                    child: Text(
                                      '$weight lb',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  _buildBottomSheetApplyButton(() {
                    controller.setMinWeight(tempMinWeight);
                    controller.setMaxWeight(tempMaxWeight);
                    Navigator.pop(context);
                  }),

                  const SizedBox(height: 30),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ✅ SINGLE _showCustomBottomSheet METHOD with black colors
  void _showCustomBottomSheet({
    required BuildContext context,
    required String title,
    String description = 'Select all that apply',
    required List<Map<String, dynamic>> options,
    required RxList<String> selectedValues,
    required Function(String, bool) onToggle,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Header with Clear Button
              Row(
                children: [
                  TextButton(
                    onPressed: () => selectedValues.clear(),
                    child: Text(
                      'Clear',
                      style: GoogleFonts.poppins(
                        color: const Color(0xff9457EB),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: 40),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),

              // 🔹 OPTIMIZED: Using Wrap instead of GridView for better performance
              Obx(
                () => Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: options.map((option) {
                    final isSelected = selectedValues.contains(option['value']);
                    return GestureDetector(
                      onTap: () => onToggle(option['value']!, !isSelected),
                      child: Container(
                        width: (MediaQuery.of(context).size.width - 64) / 2,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (option['color'] as Color).withOpacity(0.15)
                              : Colors.white12.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? (option['color'] as Color)
                                : Colors.white30,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (option['color'] as Color)
                                    : Colors.white24,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                option['icon'],
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white70,
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                overflow: TextOverflow.ellipsis,
                                option['title'],
                                style: GoogleFonts.poppins(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: option['color'] as Color,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),
              _buildBottomSheetApplyButton(() => Navigator.pop(context)),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // Helper method to format height from inches to feet and inches
  String _formatHeight(double inches) {
    int feet = (inches / 12).floor();
    int remainingInches = (inches % 12).round();
    return "$feet'$remainingInches\"";
  }
}

Widget _buildFavoriteRadioOption(
  FilterController controller,
  String title,
  String value,
) {
  return Obx(
    () => GestureDetector(
      onTap: () {
        if (controller.selectedFavorite.value == value) {
          controller.setFavorite('');
        } else {
          controller.setFavorite(value);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: controller.selectedFavorite.value == value
              ? const Color(0xff9457EB).withOpacity(0.15)
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: controller.selectedFavorite.value == value
                ? const Color(0xff9457EB)
                : Colors.white12,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: controller.selectedFavorite.value == value
                      ? const Color(0xff9457EB)
                      : Colors.white70,
                  width: 2,
                ),
                color: controller.selectedFavorite.value == value
                    ? const Color(0xff9457EB)
                    : Colors.transparent,
              ),
              child: controller.selectedFavorite.value == value
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// 🔹 Main Apply Button
Widget _buildApplyButton(VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff9457EB),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 4,
        shadowColor: const Color(0xff9457EB).withOpacity(0.5),
      ),
      child: Text(
        'Apply Filters',
        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

// 🔹 Bottom Sheet Apply Button
Widget _buildBottomSheetApplyButton(VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff9457EB),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 4,
        shadowColor: const Color(0xff9457EB).withOpacity(0.5),
      ),
      child: Text(
        'Apply',
        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
