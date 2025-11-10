import 'package:chat_app/services/profile_scrvices.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Screen/splash/splash_screen.dart';

void main() async {
  // Initialize WidgetsBinding
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences FIRST
  await SharedPreferencesService().init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
