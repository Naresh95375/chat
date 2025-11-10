import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Controller/profile_controller.dart';

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  Future<void> _saveLocation(
    String city,
    ProfileController profileController,
  ) async {
    if (city.isEmpty) {
      return;
    }

    try {
      final currentProfile = profileController.userProfile.value;
      await profileController.updateLocation(
        city: city,
        countryCode: currentProfile?.countryCode ?? 'US',
        lat: currentProfile?.lat ?? 0.0,
        lng: currentProfile?.lng ?? 0.0,
      );
      Get.back();
    } catch (e) {
      print('Error saving location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Locations',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search',
                  hintStyle: GoogleFonts.inter(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
                cursorColor: const Color(0xff9457EB),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Current Location Section
                  _buildSectionHeader('Current location'),
                  GestureDetector(
                    onTap: () =>
                        _saveLocation('Current Location', profileController),
                    child: _buildLocationItem(
                      title: 'Current location',
                      subtitle: 'Location permission needed to proceed',
                      icon: Icons.location_on_outlined,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Popular Locations Section
                  _buildSectionHeader('Popular locations'),
                  const SizedBox(height: 16),

                  // Popular cities
                  _buildPopularLocation(
                    'New York',
                    'New York, USA',
                    profileController,
                  ),
                  _buildPopularLocation(
                    'Los Angeles',
                    'California, USA',
                    profileController,
                  ),
                  _buildPopularLocation(
                    'Chicago',
                    'Illinois, USA',
                    profileController,
                  ),
                  _buildPopularLocation(
                    'Miami',
                    'Florida, USA',
                    profileController,
                  ),
                  _buildPopularLocation(
                    'London',
                    'United Kingdom',
                    profileController,
                  ),
                  _buildPopularLocation('Tokyo', 'Japan', profileController),
                  _buildPopularLocation('Paris', 'France', profileController),
                  _buildPopularLocation(
                    'Sydney',
                    'Australia',
                    profileController,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildLocationItem({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularLocation(
    String city,
    String subtitle,
    ProfileController profileController,
  ) {
    return GestureDetector(
      onTap: () => _saveLocation(city, profileController),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.location_city, color: Colors.grey, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
