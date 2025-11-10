import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  // Favorite Options
  final selectedFavorite = ''.obs;
  RxBool isDarkMode = true.obs;

  // Photos Options
  final selectedPhotos = <String>[].obs;

  // Age Filter
  final isAgeFilterEnabled = false.obs;
  final ageRange = const RangeValues(18, 78).obs;

  // NEW: Height and Weight structure with min and max
  final minHeight = Rx<int?>(null);
  final maxHeight = Rx<int?>(null);
  final minWeight = Rx<int?>(null);
  final maxWeight = Rx<int?>(null);

  // Birthday
  final birthday = Rx<DateTime?>(null);

  // More Filters Selection
  final selectedMoreFilter = ''.obs;

  // Filter Options with selected values storage
  final selectedGenders = <String>[].obs;
  final selectedRomanceTypes = <String>[].obs;
  final selectedSexualities = <String>[].obs;
  final selectedVibes = <String>[].obs;
  final selectedLookingFor = <String>[].obs;

  // Methods to get display text for selected values
  String getSelectedGendersText() {
    if (selectedGenders.isEmpty) return '';
    return selectedGenders.join(', ');
  }

  String getSelectedRomanceText() {
    if (selectedRomanceTypes.isEmpty) return '';
    return selectedRomanceTypes.join(', ');
  }

  String getSelectedSexualitiesText() {
    if (selectedSexualities.isEmpty) return '';
    return selectedSexualities.join(', ');
  }

  String getSelectedVibesText() {
    if (selectedVibes.isEmpty) return '';
    return selectedVibes.join(', ');
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
  }

  String getSelectedLookingForText() {
    if (selectedLookingFor.isEmpty) return '';
    return selectedLookingFor.join(', ');
  }

  String getAgeRangeText() {
    return '${ageRange.value.start.round()} - ${ageRange.value.end.round()} years';
  }

  // UPDATED: Height range display text for dual column
  String getHeightRangeText() {
    final min = minHeight.value;
    final max = maxHeight.value;
    if (min == null && max == null) return '';
    return '${min != null ? _formatHeight(min.toDouble()) : "No Min"} - ${max != null ? _formatHeight(max.toDouble()) : "No Max"}';
  }

  // NEW: Helper method to get height selection text for display
  String getHeightSelectionText() {
    final min = minHeight.value;
    final max = maxHeight.value;

    if (min == null && max == null) {
      return 'Height: No Minimum - No Maximum';
    } else if (min == null) {
      return 'Height: No Minimum - ${_formatHeight(max!.toDouble())}';
    } else if (max == null) {
      return 'Height: ${_formatHeight(min.toDouble())} - No Maximum';
    } else {
      return 'Height: ${_formatHeight(min.toDouble())} - ${_formatHeight(max.toDouble())}';
    }
  }

  // NEW: Weight range display text for dual column
  String getWeightRangeText() {
    final min = minWeight.value;
    final max = maxWeight.value;
    if (min == null && max == null) return '';
    return '${min != null ? '$min lb' : "No Min"} - ${max != null ? '$max lb' : "No Max"}';
  }

  // NEW: Helper method to get weight selection text for display
  String getWeightSelectionText() {
    final min = minWeight.value;
    final max = maxWeight.value;

    if (min == null && max == null) {
      return 'Weight: No Minimum - No Maximum';
    } else if (min == null) {
      return 'Weight: No Minimum - ${max}lb';
    } else if (max == null) {
      return 'Weight: ${min}lb - No Maximum';
    } else {
      return 'Weight: ${min}lb - ${max}lb';
    }
  }

  // NEW: Birthday display text
  String getBirthdayText() {
    final bday = birthday.value;
    if (bday == null) return '';
    return _formatDate(bday);
  }

  // Helper method to format height from inches to feet and inches
  String _formatHeight(double inches) {
    int feet = (inches / 12).floor();
    int remainingInches = (inches % 12).round();
    return "$feet'$remainingInches\"";
  }

  // Helper method to format date
  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }

  // Favorite Methods
  void setFavorite(String value) {
    selectedFavorite.value = value;
  }

  // Photos Methods
  void togglePhoto(String value, bool isSelected) {
    if (isSelected) {
      selectedPhotos.add(value);
    } else {
      selectedPhotos.remove(value);
    }
  }

  // Age Methods
  void toggleAgeFilter(bool enabled) {
    isAgeFilterEnabled.value = enabled;
  }

  void setAgeRange(RangeValues values) {
    ageRange.value = values;
  }

  // More Filters Methods
  void setSelectedMoreFilter(String value) {
    selectedMoreFilter.value = value;
  }

  // Gender Methods
  void toggleGender(String value, bool isSelected) {
    if (isSelected) {
      selectedGenders.add(value);
    } else {
      selectedGenders.remove(value);
    }
  }

  // Romance Type Methods
  void toggleRomanceType(String value, bool isSelected) {
    if (isSelected) {
      selectedRomanceTypes.add(value);
    } else {
      selectedRomanceTypes.remove(value);
    }
  }

  // Sexuality Methods
  void toggleSexuality(String value, bool isSelected) {
    if (isSelected) {
      selectedSexualities.add(value);
    } else {
      selectedSexualities.remove(value);
    }
  }

  // Vibes Methods
  void toggleVibe(String value, bool isSelected) {
    if (isSelected) {
      selectedVibes.add(value);
    } else {
      selectedVibes.remove(value);
    }
  }

  // Height Methods for the dual column structure
  void setMinHeight(int? height) {
    minHeight.value = height;
  }

  void setMaxHeight(int? height) {
    maxHeight.value = height;
  }

  // Weight Methods for the dual column structure
  void setMinWeight(int? weight) {
    minWeight.value = weight;
  }

  void setMaxWeight(int? weight) {
    maxWeight.value = weight;
  }

  // Birthday Methods
  void setBirthday(DateTime? date) {
    birthday.value = date;
  }

  // Looking For Methods
  void toggleLookingFor(String value, bool isSelected) {
    if (isSelected) {
      selectedLookingFor.add(value);
    } else {
      selectedLookingFor.remove(value);
    }
  }

  // Apply Filters
  void applyFilters() {
    // Implement your filter logic here
    print('Applying filters...');
    print('Selected Genders: ${selectedGenders.join(', ')}');
    print('Selected Romance Types: ${selectedRomanceTypes.join(', ')}');
    print('Height Selection: ${getHeightSelectionText()}');
    print('Weight Selection: ${getWeightSelectionText()}');
    print('Birthday: ${getBirthdayText()}');
    print('Selected Sexualities: ${selectedSexualities.join(', ')}');
    print('Selected Vibes: ${selectedVibes.join(', ')}');
    print('Selected Looking For: ${selectedLookingFor.join(', ')}');
    print('Age Range: $ageRange');
    print('Age Filter Enabled: $isAgeFilterEnabled');

    // Navigate back or show results
    Get.back();
  }

  // Clear all filters
  void clearAllFilters() {
    selectedFavorite.value = '';
    selectedPhotos.clear();
    isAgeFilterEnabled.value = false;
    ageRange.value = const RangeValues(18, 78);

    // Reset height and weight to null (no selection)
    minHeight.value = null;
    maxHeight.value = null;
    minWeight.value = null;
    maxWeight.value = null;
    birthday.value = null;

    selectedMoreFilter.value = '';
    selectedGenders.clear();
    selectedRomanceTypes.clear();
    selectedSexualities.clear();
    selectedVibes.clear();
    selectedLookingFor.clear();
  }
}
