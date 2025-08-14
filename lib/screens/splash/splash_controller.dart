import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eTemplatePad/screens/auth/login/login.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    print('SplashController: Starting navigation delay');
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    // Simple delay then navigation
    await Future.delayed(const Duration(seconds: 2));
    
    try {
      // Go directly to Login screen - simplest approach
      print('SplashController: Navigating to login screen');
      Get.offAll(() => LogIn());
    } catch (e) {
      print('Error during navigation: $e');
      // If that fails, try named route
      try {
        Get.offAllNamed('/login');
      } catch (e) {
        print('All navigation attempts failed: $e');
      }
    }
  }
}
