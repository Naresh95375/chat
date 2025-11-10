// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../Controller/privacy_controller.dart';
//
// class PrivacySettingsScreen extends StatelessWidget {
//   final PrivacyController controller = Get.put(PrivacyController());
//
//   PrivacySettingsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         backgroundColor: Colors.black,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: const Icon(Icons.arrow_back_ios, size: 20),
//         ),
//         title: Text(
//           'Privacy Settings',
//           style: GoogleFonts.poppins(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // Content
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildPrivacySetting(
//                     title: 'Stealth Mode',
//                     description:
//                         'Control your visibility. Only people you Like or message can see your profile.',
//                     value: controller.stealthMode,
//                   ),
//                   const SizedBox(height: 8),
//
//                   // Account Safety
//                   _buildPrivacySetting(
//                     title: 'Account Safety',
//                     description:
//                         'Display content that may contain sensitive information',
//                     value: controller.accountSafety,
//                   ),
//                   const SizedBox(height: 8),
//
//                   // In-thread Media Control
//                   _buildPrivacySetting(
//                     title: 'In-thread Media Control',
//                     description:
//                         'Controls the exchange of media in threads, requiring your approval before sending',
//                     value: controller.inThreadMediaControl,
//                   ),
//                   const SizedBox(height: 8),
//
//                   _buildSectionHeader('Profile control'),
//
//                   const SizedBox(height: 10),
//
//                   // Don't show my gender
//                   _buildProfileControl(
//                     title: 'Don\'t show my gender',
//                     value: controller.hideGender,
//                   ),
//
//                   const SizedBox(height: 8),
//
//                   _buildProfileControl(
//                     title: 'Don\'t show my age',
//                     value: controller.hideAge,
//                   ),
//
//                   const SizedBox(height: 8),
//
//                   // Don't show my location
//                   _buildProfileControl(
//                     title: 'Don\'t show my location',
//                     value: controller.hideLocation,
//                   ),
//
//                   const SizedBox(height: 8),
//
//                   // Don't show my sexuality
//                   _buildProfileControl(
//                     title: 'Don\'t show my sexuality',
//                     value: controller.hideSexuality,
//                   ),
//
//                   const SizedBox(height: 40),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSectionHeader(String title) {
//     return Text(
//       title,
//       style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
//     );
//   }
//
//   Widget _buildPrivacySetting({
//     required String title,
//     required String description,
//     required RxBool value,
//   }) {
//     return Obx(
//       () => Container(
//         decoration: BoxDecoration(
//           color: Colors.white10,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: GoogleFonts.inter(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     description,
//                     style: GoogleFonts.inter(
//                       color: Colors.grey,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 16),
//             Switch(
//               value: value.value,
//               onChanged: (newValue) => value.value = newValue,
//               activeColor: const Color(0xff9457EB),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildProfileControl({required String title, required RxBool value}) {
//     return Obx(
//       () => Container(
//         decoration: BoxDecoration(
//           color: Colors.white10,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 title,
//                 style: GoogleFonts.inter(
//                   color: Colors.white,
//                   fontSize: 17,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Switch(
//               value: value.value,
//               onChanged: (newValue) => value.value = newValue,
//               activeColor: const Color(0xff9457EB),
//               trackColor: MaterialStateProperty.all(Colors.grey[800]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controller/privacy_controller.dart';

class PrivacySettingsScreen extends StatelessWidget {
  final PrivacyController controller = Get.put(PrivacyController());

  PrivacySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Privacy & Security',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Privacy Controls Section
            _buildSectionHeader(
              title: "Privacy Controls",
              subtitle: "Manage your visibility and content preferences",
            ),
            SizedBox(height: 16),

            _buildPrivacyCard(
              icon: Icons.visibility_outlined,
              title: "Profile Visibility",
              subtitle: "Stealth Mode",
              description:
                  "Control who can see your profile. Enable to only show profile to people you like or message.",
              value: controller.stealthMode,
              iconColor: Color(0xFF6366F1),
              iconBgColor: Color(0xFF6366F1).withOpacity(0.15),
            ),
            SizedBox(height: 12),

            _buildPrivacyCard(
              icon: Icons.shield_outlined,
              title: "Content Safety",
              subtitle: "Sensitive Content",
              description:
                  "Choose whether to display content that may contain sensitive information.",
              value: controller.accountSafety,
              iconColor: Color(0xFF10B981),
              iconBgColor: Color(0xFF10B981).withOpacity(0.15),
            ),
            SizedBox(height: 12),

            _buildPrivacyCard(
              icon: Icons.photo_filter_outlined,
              title: "Media Control",
              subtitle: "Thread Approval",
              description:
                  "Require your approval before media can be sent in conversation threads.",
              value: controller.inThreadMediaControl,
              iconColor: Color(0xFFF59E0B),
              iconBgColor: Color(0xFFF59E0B).withOpacity(0.15),
            ),

            SizedBox(height: 32),

            // Profile Information Section
            _buildSectionHeader(
              title: "Profile Information",
              subtitle: "Choose what information to display on your profile",
            ),
            SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  _buildProfileOption(
                    icon: Icons.person_outline,
                    title: "Gender",
                    subtitle: "Hide my gender from profile",
                    value: controller.hideGender,
                  ),
                  _buildProfileDivider(),
                  _buildProfileOption(
                    icon: Icons.cake_outlined,
                    title: "Age",
                    subtitle: "Hide my age from profile",
                    value: controller.hideAge,
                  ),
                  _buildProfileDivider(),
                  _buildProfileOption(
                    icon: Icons.location_on_outlined,
                    title: "Location",
                    subtitle: "Hide my location from profile",
                    value: controller.hideLocation,
                  ),
                  _buildProfileDivider(),
                  _buildProfileOption(
                    icon: Icons.favorite_outline,
                    title: "Sexuality",
                    subtitle: "Hide my sexuality from profile",
                    value: controller.hideSexuality,
                  ),
                ],
              ),
            ),

            SizedBox(height: 32),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6366F1).withOpacity(0.15),
                    Color(0xFF8B5CF6).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.security_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Privacy First',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Your privacy settings help you control your online experience and protect your personal information.',
                          style: GoogleFonts.inter(
                            color: Colors.grey[300],
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 4),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            color: Colors.grey[400],
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildPrivacyCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    required RxBool value,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: value.value
                ? iconColor.withOpacity(0.3)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),

              SizedBox(width: 16),

              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: iconColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      description,
                      style: GoogleFonts.inter(
                        color: Colors.grey[400],
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 16),

              // Custom Toggle
              _buildCustomToggle(value, iconColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomToggle(RxBool value, Color activeColor) {
    return GestureDetector(
      onTap: () => value.value = !value.value,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: 48,
        height: 28,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: value.value ? activeColor : Color(0xFF374151),
          boxShadow: [
            if (value.value)
              BoxShadow(
                color: activeColor.withOpacity(0.4),
                blurRadius: 8,
                spreadRadius: 1,
              ),
          ],
        ),
        child: AnimatedAlign(
          duration: Duration(milliseconds: 300),
          alignment: value.value ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: value.value
                  ? Icon(Icons.check_rounded, color: activeColor, size: 14)
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required RxBool value,
  }) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.grey[400], size: 20),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.grey[400],
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            _buildCustomToggle(value, Color(0xFF6366F1)),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(color: Colors.white.withOpacity(0.1), height: 1),
    );
  }
}
