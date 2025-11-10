// lib/screen/splash_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Controller/lookup_controller.dart';
import '../bottom_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final LookupController _lookupController = Get.find<LookupController>();
  String _statusMessage = 'Initializing...';
  String _cacheStatus = 'Checking cache...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    print('🚀 Initializing app...');
    setState(() {
      _statusMessage = 'Loading lookup data...';
      _cacheStatus = 'Checking for cached data...';
    });

    // Load lookup data (will use cache if available)
    await _lookupController.loadAllLookupData();

    // Update UI status based on cache usage
    if (_lookupController.usingCachedData.value) {
      setState(() {
        _statusMessage = 'Ready!';
        _cacheStatus = 'Using cached data (valid for 7 days)';
        _isLoading = false;
      });
      print('✅ Using cached lookup data');
    } else {
      setState(() {
        _statusMessage = 'Ready!';
        _cacheStatus = 'Loaded fresh data (saved for 7 days)';
        _isLoading = false;
      });
      print('✅ Fresh lookup data loaded from API');
    }

    // Print cache status
    await _lookupController.printCacheStatus();

    // Brief delay to show status
    await Future.delayed(const Duration(seconds: 2));

    // Navigate to main app
    Get.offAll(() => const BottomNavBar());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xff9457EB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.chat, color: Colors.white, size: 50),
            ),
            const SizedBox(height: 30),
            const Text(
              'Chat App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              _statusMessage,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 15),
            Text(
              _cacheStatus,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            _isLoading
                ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xff9457EB),
                    ),
                  )
                : const Icon(Icons.check_circle, color: Colors.green, size: 40),
            const SizedBox(height: 20),
            Obx(
              () => Text(
                _lookupController.usingCachedData.value
                    ? '🚀 Fast startup with cached data'
                    : '📡 Connected to server',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
