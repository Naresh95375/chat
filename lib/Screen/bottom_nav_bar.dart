import 'package:chat_app/Screen/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../constants/constants.dart';
import 'Home/Home_screen.dart';
import 'chat/message_screen.dart';

class BottomNavBar extends StatefulWidget {
  final int initialTabIndex;
  final bool openReminder;
  final String? reminderId;

  const BottomNavBar({
    super.key,
    this.initialTabIndex = 1,
    this.openReminder = false,
    this.reminderId,
  });

  @override
  State<BottomNavBar> createState() => BottomNavBarState();
}

class BottomNavBarState extends State<BottomNavBar> {
  late PersistentTabController _controller;

  var keyProfile = UniqueKey();
  var keyHome = UniqueKey();
  var keyMessage = UniqueKey();

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: widget.initialTabIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      if (index == 0) keyProfile = UniqueKey();
      if (index == 1) keyHome = UniqueKey();
      if (index == 2) keyMessage = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      margin: const EdgeInsets.symmetric(horizontal: 0),
      handleAndroidBackButtonPress: false,
      resizeToAvoidBottomInset: true,
      stateManagement: false,
      hideNavigationBarWhenKeyboardAppears: false,
      padding: const EdgeInsets.only(top: 8),
      backgroundColor: Colors.black,
      decoration: NavBarDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      onItemSelected: (index) {
        _onItemTapped(index);
        if (index == 0 || index == 2) {
          FocusScope.of(context).unfocus();
        }
      },
      animationSettings: NavBarAnimationSettings(
        navBarItemAnimation: const ItemAnimationSettings(
          duration: Duration(milliseconds: 200),
          curve: Curves.ease,
        ),
        screenTransitionAnimation: ScreenTransitionAnimationSettings(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          screenTransitionAnimationType: ScreenTransitionAnimationType.slide,
        ),
      ),
      confineToSafeArea: true,
      navBarStyle: NavBarStyle.style16,
      navBarHeight: kBottomNavigationBarHeight,
    );
  }

  List<Widget> _buildScreens() {
    return [
      ProfileScreen(key: keyProfile),
      HomeScreen(key: keyHome),
      MessagesScreen(key: keyMessage),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(Icons.person_outline),
        title: 'Profile',
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w400),
        activeColorPrimary: appColor,
        inactiveColorPrimary: inactiveColor,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.home_outlined, color: inactiveColor),
        title: 'Home',
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w400),
        activeColorPrimary: appColor,
        inactiveColorPrimary: inactiveColor,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(FontAwesomeIcons.message),
        title: 'Chat',
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w400),
        activeColorPrimary: appColor,
        inactiveColorPrimary: inactiveColor,
      ),
    ];
  }
}
