import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var profiles = <dynamic>[].obs;
  var isLoading = true.obs;
  var currentProfileIndex = 0.obs; // ADD THIS LINE

  @override
  void onInit() {
    super.onInit();
    loadProfiles();
  }

  Future<void> loadProfiles() async {
    isLoading.value = true;
    try {
      final String response = await rootBundle.loadString('assets/data.json');
      final List<dynamic> loadedProfiles = jsonDecode(response);
      profiles.value = loadedProfiles;
    } catch (e) {
      profiles.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  bool onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    return true;
  }

  bool onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    return true;
  }
}
