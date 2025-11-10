import 'package:chat_app/Screen/profile/component/Looking_screen.dart';
import 'package:chat_app/Screen/profile/component/basicinfo/basic_info_screen.dart';
import 'package:chat_app/Screen/profile/component/gender_identity_screen.dart';
import 'package:chat_app/Screen/profile/component/height_screen.dart';
import 'package:chat_app/Screen/profile/component/preview_screen.dart';
import 'package:chat_app/Screen/profile/component/privacy_screen.dart';
import 'package:chat_app/Screen/profile/component/relationship_status_screen.dart';
import 'package:chat_app/Screen/profile/component/romance_type_screen.dart';
import 'package:chat_app/Screen/profile/component/sexuality_screen.dart';
import 'package:chat_app/Screen/profile/component/vibes_screen.dart';
import 'package:chat_app/Screen/profile/component/weight_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:shimmer/shimmer.dart';

import '../../Controller/lookup_controller.dart';
import '../../Controller/profile_controller.dart';
import '../../model/profile_model.dart';
import 'component/body_hair_screen.dart';
import 'component/interesta_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController _profileController = Get.find<ProfileController>();
  final LookupController _lookupController = Get.find<LookupController>();
  final int publicItemCount = 6;
  final int privateItemCount = 3;

  final TextEditingController _bioController = TextEditingController();
  final ValueNotifier<bool> _showSaveButton = ValueNotifier(false);
  final ValueNotifier<int> _bioCharCount = ValueNotifier<int>(0);

  // These will be populated from API data
  String selectedRelationshipStatus = '';
  String selectedHeight = '';
  String selectedWeight = '';
  String selectedBodyHair = '';

  @override
  void initState() {
    super.initState();

    // Initialize bio from profile data when available
    _initializeBioFromProfile();

    _bioController.addListener(_onBioTextChanged);

    // Listen for profile updates to refresh bio
    ever(_profileController.userProfile, (profile) {
      if (profile != null) {
        _updateBioFromProfile(profile);
      }
    });
  }

  void _initializeBioFromProfile() {
    final currentBio = _profileController.bio;
    _bioController.text = currentBio;
    _bioCharCount.value = currentBio.length;
    _showSaveButton.value = false;
  }

  void _updateBioFromProfile(UserProfile profile) {
    if (_bioController.text != profile.bio) {
      _bioController.text = profile.bio;
      _bioCharCount.value = profile.bio.length;
      _showSaveButton.value = false;
    }
  }

  void _onBioTextChanged() {
    _bioCharCount.value = _bioController.text.length;
    final currentProfileBio = _profileController.bio;
    _showSaveButton.value =
        _bioController.text != currentProfileBio &&
        _bioController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _bioController.dispose();
    _showSaveButton.dispose();
    _bioCharCount.dispose();
    super.dispose();
  }

  Future<void> _saveBio(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final success = await _profileController.updateProfileBio(
      _bioController.text,
    );
    if (success) {
      _showSaveButton.value = false;
      print('✅ Bio updated successfully');
    } else {
      print('❌ Failed to update bio');
    }
  }

  void _showAddFacePhotoBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xff212121),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          decoration: const BoxDecoration(
            color: Color(0xff212121),
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 50,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[700],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Title
              Text(
                "Add Your Main Profile Photo",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Use a face photo as your main to enhance interactions and circumvent app restrictions.",
                  style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 200,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: const DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/boy.jpg'),
                      ),
                    ),
                  ),

                  Container(
                    height: 200,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: const DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/girl.jpg'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Add Main Photo Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showAddMediaBottomSheet(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff9457EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 24,
                    ),
                  ),
                  child: Text(
                    "Add Main Photo",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showAddMediaBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xff212121),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: const BoxDecoration(
            color: Color(0xff212121),
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[700],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Center(
                child: Text(
                  "Add media",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Option 1: Photos
              _buildMediaOption(
                icon: Icons.photo_camera_back,
                label: "Photos",
                onTap: () {
                  Get.back();
                  // Add your photo selection logic here
                },
              ),

              // Option 2: Videos
              _buildMediaOption(
                icon: Icons.videocam_outlined,
                label: "Videos",
                onTap: () {
                  Get.back();
                  // Add your video selection logic here
                },
              ),

              // Option 3: Camera
              _buildMediaOption(
                icon: Icons.camera_alt_outlined,
                label: "Camera",
                onTap: () {
                  Get.back();
                  // Add your camera logic here
                },
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMediaOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const Spacer(),
            const Icon(Icons.navigate_next_outlined, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivateAlbumHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        'Private Album',
        style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      Text(
        '0 of 3',
        style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
      ),
    ],
  );

  Widget _buildSectionHeader(String title) => Text(
    title,
    style: GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  );

  Widget _buildReorderText() => Text(
    'Hold and drag media to reorder',
    style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
  );

  Widget _buildPhotoGrid(int itemCount, {bool isPrivate = false}) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        mainAxisExtent: 180,
      ),
      itemBuilder: (context, index) {
        // For first item, show text content
        if (index == 0 && !isPrivate) {
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              _showAddFacePhotoBottomSheet(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff9457EB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Add Face\nPhoto',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    radius: 15,
                    child: const Icon(
                      CupertinoIcons.add,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // For other items, show regular add button with existing bottom sheet
        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            _showAddMediaBottomSheet(context);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(Icons.add, color: Colors.grey, size: 28),
                ),
                if (isPrivate)
                  const Positioned(
                    top: 8,
                    left: 8,
                    child: Icon(Icons.lock, color: Colors.white, size: 12),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader(BuildContext context) => GestureDetector(
    onTap: () {
      PersistentNavBarNavigator.pushNewScreen(
        context,
        screen: BasicInfoScreen(),
        withNavBar: false,
      );
    },
    child: Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${_profileController.displayName}',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.verified_outlined,
                      color:
                          _profileController.userProfile.value?.isVerified ==
                              true
                          ? Colors.blue
                          : Colors.grey,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _profileController.location,
                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    ),
  );

  Widget _buildInfoField(
    String label,
    String value,
    IconData icon,
    BuildContext context,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScope.of(context).unfocus();
        if (onTap != null) onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white10,
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: GetBuilder<ProfileController>(
                builder: (controller) {
                  String displayValue = value;
                  String countText = '';

                  if (label == 'Interests' && controller.interestsCount > 0) {
                    countText = ' • ${controller.interestsCount} selected';
                  } else if (label == 'Vibes' && controller.vibesCount > 0) {
                    countText = ' • ${controller.vibesCount} selected';
                  }

                  return value.isEmpty || value == 'Not set'
                      ? Text(
                          label,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: value,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  if (countText.isNotEmpty)
                                    TextSpan(
                                      text: countText,
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: const Color(0xff9457EB),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        );
                },
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }

  // Shimmer loading similar to message screen
  Widget _buildShimmerProfileScreen() {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Shimmer.fromColors(
          baseColor: Colors.grey[700]!,
          highlightColor: Colors.grey[500]!,
          child: Container(
            width: 120,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.grey[700],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        actions: [
          Shimmer.fromColors(
            baseColor: Colors.grey[700]!,
            highlightColor: Colors.grey[500]!,
            child: Container(
              margin: const EdgeInsets.all(8),
              width: 60,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.grey[700],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header Shimmer
            _buildShimmerProfileHeader(),
            const SizedBox(height: 30),

            // About me section
            _buildShimmerSectionTitle(),
            const SizedBox(height: 10),
            _buildShimmerBioSection(),
            const SizedBox(height: 30),

            // Public photos section
            _buildShimmerSectionTitle(width: 160),
            const SizedBox(height: 16),
            _buildShimmerPhotoGrid(publicItemCount),
            const SizedBox(height: 30),

            // Private album section
            _buildShimmerPrivateAlbumHeader(),
            const SizedBox(height: 16),
            _buildShimmerPhotoGrid(privateItemCount),
            const SizedBox(height: 30),

            // More about you section
            _buildShimmerSectionTitle(width: 140),
            const SizedBox(height: 10),
            _buildShimmerInfoSection(5),
            const SizedBox(height: 30),

            // Body status section
            _buildShimmerSectionTitle(width: 100),
            const SizedBox(height: 10),
            _buildShimmerInfoSection(3),
            const SizedBox(height: 30),

            // Additional information section
            _buildShimmerSectionTitle(width: 180),
            const SizedBox(height: 10),
            _buildShimmerInfoSection(2),
            const SizedBox(height: 30),

            // Profile security section
            _buildShimmerSectionTitle(width: 140),
            const SizedBox(height: 10),
            _buildShimmerInfoSection(1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerProfileHeader() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildShimmerSectionTitle({double width = 120}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: width,
        height: 24,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Widget _buildShimmerBioSection() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildShimmerPhotoGrid(int itemCount) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        mainAxisExtent: 180,
      ),
      itemBuilder: (context, index) => Shimmer.fromColors(
        baseColor: Colors.grey[800]!,
        highlightColor: Colors.grey[700]!,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerPrivateAlbumHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[700]!,
          child: Container(
            width: 120,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[700]!,
          child: Container(
            width: 40,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerInfoSection(int itemCount) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: List.generate(
            itemCount,
            (index) => Column(
              children: [
                _buildShimmerInfoRow(),
                if (index < itemCount - 1) const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerInfoRow() {
    return Row(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 120,
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 80,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Show authentication status
      if (_profileController.authStatus.value.contains('failed')) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 64),
              const SizedBox(height: 16),
              Text(
                'Authentication Failed',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _profileController.authStatus.value,
                style: GoogleFonts.poppins(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Please check your API credentials',
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => _profileController.reloadData(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff9457EB),
                ),
                child: Text(
                  'Retry',
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      }

      if (_profileController.isLoading.value &&
          _profileController.userProfile.value == null) {
        return _buildShimmerProfileScreen();
      }

      if (_profileController.errorMessage.value.isNotEmpty) {
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: Colors.black,
            title: Text(
              'Edit Profile',
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.warning_amber, color: Colors.orange, size: 64),
                const SizedBox(height: 16),
                Text(
                  'Error loading profile',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    _profileController.errorMessage.value,
                    style: GoogleFonts.poppins(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => _profileController.reloadData(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff9457EB),
                  ),
                  child: Text(
                    'Retry',
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: Colors.black,
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Edit Profile',
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: PreviewScreen(),
                    withNavBar: true,
                  );
                },
                child: Text(
                  'Preview',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xff9457EB),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
          centerTitle: false,
        ),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileHeader(context),
                  const SizedBox(height: 30),

                  // About me section with bio
                  _buildSectionHeader('About me'),
                  const SizedBox(height: 10),

                  // Bio text field
                  Container(
                    width: double.infinity,
                    height: 150,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _bioController,
                      maxLines: null,
                      maxLength: 200,
                      maxLengthEnforcement: MaxLengthEnforcement.enforced,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Add a bio to introduce yourself',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                        border: InputBorder.none,
                        counterText: "",
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Character count
                  ValueListenableBuilder<int>(
                    valueListenable: _bioCharCount,
                    builder: (context, count, _) {
                      return Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '$count/200',
                          style: GoogleFonts.poppins(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),

                  // Save button
                  ValueListenableBuilder<bool>(
                    valueListenable: _showSaveButton,
                    builder: (context, show, _) {
                      if (!show) return const SizedBox.shrink();
                      return Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () => _saveBio(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff9457EB),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 10,
                            ),
                          ),
                          child: Obx(() {
                            return _profileController.isLoading.value
                                ? SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    "Save",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                          }),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                  _buildSectionHeader('Public photo & video'),
                  const SizedBox(height: 16),
                  _buildPhotoGrid(publicItemCount, isPrivate: false),
                  const SizedBox(height: 8),
                  _buildReorderText(),
                  const SizedBox(height: 30),

                  // Private Album Section
                  _buildPrivateAlbumHeader(),
                  const SizedBox(height: 16),
                  _buildPhotoGrid(privateItemCount, isPrivate: true),
                  const SizedBox(height: 8),
                  _buildReorderText(),
                  const SizedBox(height: 30),

                  // More About You Section
                  _buildSectionHeader('More about you'),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _buildInfoField(
                          'Gender Identity',
                          _profileController.genderIdentityName,
                          CupertinoIcons.infinite,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: GenderIdentityScreen(),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Romance type',
                          _profileController.romanceTypeName,
                          Icons.favorite_border_outlined,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: RomanceTypeScreen(),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Sexuality',
                          _profileController.sexualityName,
                          CupertinoIcons.person,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: SexualityScreen(),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Looking for',
                          _profileController.lookingForNames,
                          CupertinoIcons.search,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: LookingScreen(),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Relationship Status',
                          selectedRelationshipStatus.isEmpty
                              ? 'Not set'
                              : selectedRelationshipStatus,
                          CupertinoIcons.square_favorites,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: RelationshipStatusScreen(
                                initialStatus:
                                    selectedRelationshipStatus.isEmpty
                                    ? null
                                    : selectedRelationshipStatus,
                                onStatusSelected: (String newStatus) {
                                  setState(() {
                                    selectedRelationshipStatus = newStatus;
                                  });
                                },
                              ),
                              withNavBar: false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                  _buildSectionHeader('Body Status'),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _buildInfoField(
                          'Height',
                          selectedHeight.isEmpty ? 'Not set' : selectedHeight,
                          CupertinoIcons.arrow_up_down,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: HeightSelectionScreen(
                                initialHeight: selectedHeight.isEmpty
                                    ? null
                                    : selectedHeight,
                                onHeightSelected: (String newHeight) {
                                  setState(() {
                                    selectedHeight = newHeight;
                                  });
                                },
                              ),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Weight',
                          selectedWeight.isEmpty ? 'Not set' : selectedWeight,
                          Icons.monitor_weight_outlined,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: WeightSelectionScreen(
                                initialWeight: selectedWeight.isEmpty
                                    ? null
                                    : selectedWeight,
                                onWeightSelected: (String newWeight) {
                                  setState(() {
                                    selectedWeight = newWeight;
                                  });
                                },
                              ),
                              withNavBar: false,
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildInfoField(
                          'Body Hair',
                          selectedBodyHair.isEmpty
                              ? 'Not set'
                              : selectedBodyHair,
                          Icons.face_retouching_natural,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: BodyHairSelectionScreen(
                                initialBodyHair: selectedBodyHair.isEmpty
                                    ? null
                                    : selectedBodyHair,
                                onBodyHairSelected: (String newBodyHair) {
                                  setState(() {
                                    selectedBodyHair = newBodyHair;
                                  });
                                },
                              ),
                              withNavBar: false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSectionHeader('Additional information'),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        // In your profile screen build method
                        _buildInfoField(
                          'Interests',
                          _profileController.interestDisplayText,
                          CupertinoIcons.game_controller,
                          context,
                          () {
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: InterestsScreen(),
                              withNavBar: false,
                            );
                          },
                        ),

                        _buildInfoField(
                          'Vibes',
                          _profileController.vibesDisplayText,
                          CupertinoIcons.music_note,
                          context,
                          () {
                            // Navigate to Vibes screen (implement similar to InterestsScreen)
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: VibesScreen(),
                              withNavBar: false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  _buildSectionHeader('Profile security'),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _buildInfoField(
                      'Privacy settings',
                      '',
                      Icons.lock_open,
                      context,
                      () {
                        PersistentNavBarNavigator.pushNewScreen(
                          context,
                          screen: PrivacySettingsScreen(),
                          withNavBar: false,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
