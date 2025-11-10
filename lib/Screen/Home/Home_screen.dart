import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:shimmer/shimmer.dart';

import '../../Controller/home_controller.dart';
import '../../utils/common_card.dart';
import 'component/filters.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());
  final CardSwiperController _cardSwiperController = CardSwiperController();
  final Map<int, int> _profileImageIndices = {};

  void _goToNextProfile() {
    _cardSwiperController.swipe(CardSwiperDirection.left);
  }

  void _goToPreviousProfile() {
    _cardSwiperController.swipe(CardSwiperDirection.right);
  }

  void _onImageIndexChanged(int profileIndex, int newIndex) {
    setState(() {
      _profileImageIndices[profileIndex] = newIndex;
    });
  }

  int _getCurrentImageIndex(int profileIndex) {
    return _profileImageIndices[profileIndex] ?? 0;
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    if (currentIndex == null) return false;

    // Update the current profile index in controller
    controller.currentProfileIndex.value = currentIndex;

    return true;
  }

  bool _onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    if (previousIndex == null) return false;

    // Update the current profile index in controller
    controller.currentProfileIndex.value = currentIndex;

    return true;
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        margin: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Shimmer for image
            Container(
              height: MediaQuery.of(context).size.height * 0.56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            const SizedBox(height: 20),
            // Shimmer for user info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Container(
                    height: 20,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 15,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          'Taimi',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          _buildIconButton(
            icon: Icons.undo_rounded,
            onTap: () {
              _cardSwiperController.undo();
            },
          ),
          const SizedBox(width: 12),
          _buildIconButton(
            icon: Icons.tune,
            onTap: () {
              PersistentNavBarNavigator.pushNewScreen(
                context,
                screen: FilterScreen(),
                withNavBar: false,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return _buildShimmerLoading();
                }

                if (controller.profiles.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          color: Colors.white54,
                          size: 60,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "No profiles found",
                          style: GoogleFonts.poppins(
                            color: Colors.white54,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return CardSwiper(
                  controller: _cardSwiperController,
                  cardsCount: controller.profiles.length,
                  onSwipe: _onSwipe,
                  onUndo: _onUndo,
                  numberOfCardsDisplayed: 1,
                  backCardOffset: const Offset(0, 0),
                  padding: const EdgeInsets.all(0),
                  cardBuilder:
                      (
                        context,
                        index,
                        horizontalThresholdPercentage,
                        verticalThresholdPercentage,
                      ) {
                        final profile = controller.profiles[index];
                        return ProfileCard(
                          profile: profile,
                          currentImageIndex: _getCurrentImageIndex(index),
                          onNextProfile: _goToNextProfile,
                          onPreviousProfile: _goToPreviousProfile,
                          hasNextProfile:
                              index < controller.profiles.length - 1,
                          hasPreviousProfile: index > 0,
                          onImageIndexChanged: (newIndex) {
                            _onImageIndexChanged(index, newIndex);
                          },
                        );
                      },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
