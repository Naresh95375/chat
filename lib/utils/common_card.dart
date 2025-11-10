import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class ProfileCard extends StatelessWidget {
  final Map<String, dynamic> profile;
  final int currentImageIndex;
  final VoidCallback? onNextProfile;
  final VoidCallback? onPreviousProfile;
  final bool hasNextProfile;
  final bool hasPreviousProfile;
  final ValueChanged<int>? onImageIndexChanged;

  const ProfileCard({
    super.key,
    required this.profile,
    this.currentImageIndex = 0,
    this.onNextProfile,
    this.onPreviousProfile,
    this.hasNextProfile = false,
    this.hasPreviousProfile = false,
    this.onImageIndexChanged,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> images = List<String>.from(
      profile["images"] ?? [profile["image"] ?? ""],
    );

    return _ProfileCardBody(
      profile: profile,
      images: images,
      currentImageIndex: currentImageIndex,
      onNextProfile: onNextProfile,
      onPreviousProfile: onPreviousProfile,
      hasNextProfile: hasNextProfile,
      hasPreviousProfile: hasPreviousProfile,
      onImageIndexChanged: onImageIndexChanged,
    );
  }
}

class _ProfileCardBody extends StatefulWidget {
  final Map<String, dynamic> profile;
  final List<String> images;
  final int currentImageIndex;
  final VoidCallback? onNextProfile;
  final VoidCallback? onPreviousProfile;
  final bool hasNextProfile;
  final bool hasPreviousProfile;
  final ValueChanged<int>? onImageIndexChanged;

  const _ProfileCardBody({
    required this.profile,
    required this.images,
    required this.currentImageIndex,
    this.onNextProfile,
    this.onPreviousProfile,
    this.hasNextProfile = false,
    this.hasPreviousProfile = false,
    this.onImageIndexChanged,
  });

  @override
  State<_ProfileCardBody> createState() => _ProfileCardBodyState();
}

class _ProfileCardBodyState extends State<_ProfileCardBody> {
  late int _currentImageIndex;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _currentImageIndex = widget.currentImageIndex;
  }

  void _onImageChanged(int index) {
    setState(() {
      _currentImageIndex = index;
    });
    widget.onImageIndexChanged?.call(index);
  }

  void _navigateToNextImage() {
    if (_currentImageIndex < widget.images.length - 1) {
      final nextIndex = _currentImageIndex + 1;
      _onImageChanged(nextIndex);
    }
  }

  void _navigateToPreviousImage() {
    if (_currentImageIndex > 0) {
      final prevIndex = _currentImageIndex - 1;
      _onImageChanged(prevIndex);
    }
  }

  // Check if left button should be visible
  bool get _showLeftButton {
    return _currentImageIndex > 0;
  }

  // Check if right button should be visible
  bool get _showRightButton {
    return _currentImageIndex < widget.images.length - 1;
  }

  // Handle left button tap
  void _onLeftButtonTap() {
    if (_currentImageIndex > 0) {
      // Navigate to previous image
      _navigateToPreviousImage();
    } else if (widget.hasPreviousProfile) {
      // Navigate to previous profile
      widget.onPreviousProfile?.call();
    }
  }

  // Handle right button tap
  void _onRightButtonTap() {
    if (_currentImageIndex < widget.images.length - 1) {
      // Navigate to next image
      _navigateToNextImage();
    } else if (widget.hasNextProfile) {
      // Navigate to next profile
      widget.onNextProfile?.call();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                // IMAGE CONTAINER WITH NAVIGATION BUTTONS (NO SWIPE)
                Stack(
                  children: [
                    // AnimatedSwitcher for smooth image transitions
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Container(
                        key: ValueKey(
                          _currentImageIndex,
                        ), // Important for animation
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: CachedNetworkImage(
                            imageUrl: widget.images[_currentImageIndex],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey[800]!,
                              highlightColor: Colors.grey[700]!,
                              child: Container(color: Colors.grey[800]),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.grey[800],
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 50,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // LEFT NAVIGATION BUTTON - Only show when applicable
                    if (_showLeftButton)
                      Positioned(
                        left: 16,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: GestureDetector(
                            onTap: _onLeftButtonTap,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.chevron_left,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),

                    // RIGHT NAVIGATION BUTTON - Only show when applicable
                    if (_showRightButton)
                      Positioned(
                        right: 16,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: GestureDetector(
                            onTap: _onRightButtonTap,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.chevron_right,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),

                    // IMAGE COUNTER
                    if (widget.images.length > 1)
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_currentImageIndex + 1}/${widget.images.length}',
                            style: GoogleFonts.poppins(
                              color: Colors.white38,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 12),
                _buildAboutMeSection(),
                const SizedBox(height: 12),

                if (widget.profile["privatePicsCount"] != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: _buildPrivateAlbumSection(),
                  ),

                const SizedBox(height: 12),

                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      _buildInfoTile(
                        Icons.person_outline,
                        widget.profile["gender"],
                      ),
                      _buildInfoTile(
                        Icons.person_pin_outlined,
                        widget.profile["orientation"],
                      ),
                      _buildInfoTile(
                        Icons.favorite_border_outlined,
                        widget.profile["relationship"],
                      ),
                      _buildInfoTile(
                        Icons.location_on_outlined,
                        widget.profile["location"],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
                _buildLookingForSection(),
                const SizedBox(height: 12),
                _buildInterestsSection(),
                const SizedBox(height: 12),
                _buildChatBox(),
                const SizedBox(height: 80),
              ],
            ),
          ),

          // TOP NAME & STATUS
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: _buildTopBar(),
          ),
          Positioned(
            bottom: 130,
            left: 0,
            right: 0,
            child: _buildActionButtons(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // CLOSE BUTTON (Swipe Left) - Gradient red
          _buildCircleButton(
            icon: Icons.close,
            iconColor: Colors.white,
            gradient: const LinearGradient(
              colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),

            size: 50,
            onTap: widget.onNextProfile,
          ),

          // BLOCK BUTTON - Simple outline
          _buildCircleButton(
            icon: Icons.block,
            iconColor: Colors.white,
            backgroundColor: Colors.transparent,
            borderColor: Colors.white,
            size: 45,
            onTap: () {}, // Add your block functionality here
          ),

          // SHARE BUTTON - Simple outline
          _buildCircleButton(
            icon: Icons.share,
            iconColor: Colors.white,
            backgroundColor: Colors.transparent,
            borderColor: Colors.white,
            size: 45,
            onTap: () {},
          ),

          // LIKE BUTTON (Swipe Right) - Gradient green
          _buildCircleButton(
            icon: Icons.favorite,
            iconColor: Colors.white,
            gradient: const LinearGradient(
              colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            size: 50,
            onTap: widget.onPreviousProfile,
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required Color iconColor,
    Gradient? gradient,
    Color backgroundColor = Colors.transparent,
    Color borderColor = Colors.transparent,
    double size = 50,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null ? backgroundColor : null,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: 2),
          boxShadow: gradient != null
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Icon(icon, color: iconColor, size: size * 0.5),
      ),
    );
  }

  Widget _buildTopBar() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Text(
                    "${widget.profile["name"] ?? "Unknown"}",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.verified,
                    color: Colors.blueAccent,
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              "Active today",
              style: GoogleFonts.poppins(
                color: Colors.green,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutMeSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(CupertinoIcons.quote_bubble, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                "About me",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Looking for two way friendship for long term.',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          Text(
            'If not active here you can connect on insta',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          Text(
            'IG:@Kharatrohan',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivateAlbumSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Private album",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Request access unlocks with a mutual Like.",
            style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 100,
              width: 100,
              decoration: const BoxDecoration(color: Colors.white30),
              child: Image.asset('assets/images/hide.jpg', fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              height: 48,
              decoration: const BoxDecoration(color: Color(0xff9457EB)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.thumb_up, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(
                    " Like & request access",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              height: 48,
              decoration: const BoxDecoration(color: Colors.white10),
              child: Center(
                child: Text(
                  "Add my private cards",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String? value) {
    if (value == null || value.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 22),
          const SizedBox(width: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLookingForSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(CupertinoIcons.search, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                "Looking for",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [_buildChip("Long-term"), _buildChip("Short-term")],
          ),
        ],
      ),
    );
  }

  Widget _buildInterestsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(CupertinoIcons.gamecontroller, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                "Interests",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [_buildChip("Photography"), _buildChip("Camping")],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildChatBox() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 15,
                width: 15,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chat, size: 10, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Text(
                " Start Instant Chat now",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            "Skip the wait, get your message unblurred, and continue messaging.",
            style: GoogleFonts.poppins(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Container(
              height: 45,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Type your message",
                  hintStyle: GoogleFonts.poppins(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                style: GoogleFonts.poppins(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
