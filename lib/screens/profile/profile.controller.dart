import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../shared/controllers/auth.controller.dart';
import '../../shared/models/user.model.dart';

class ProfileController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final Rx<User?> user = Rx<User?>(null);

  // Observable user data for the profile
  final RxString fullName = ''.obs;
  final RxString email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Load user data when controller initializes
    fetchUserProfile();
  }

  // Fetch current user profile
  Future<void> fetchUserProfile() async {
    isLoading.value = true;
    error.value = '';

    try {
      // Check if user is logged in
      if (!_authController.isLoggedIn.value) {
        throw Exception('User not logged in');
      }

      // Get user data directly from auth controller's observable
      final userData = _authController.currentUser.value;
      user.value = userData;

      // Update the profile data
      if (userData != null) {
        // Combine first and last name for full name
        final firstName = userData.firstName;
        final lastName = userData.lastName;
        fullName.value = '$firstName $lastName'.trim();

        // Set email
        email.value = userData.email;
      }
    } catch (e) {
      print("Error fetching user profile: ${e.toString()}");
      error.value = e.toString();

      // Show the error to the user
      Get.snackbar(
        'Error Loading Profile',
        'Could not load your profile information.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Log out the user
  void logout() {
    try {
      _authController.logout();

      // Navigate to login screen
      Get.offAllNamed('/login');

      Get.snackbar(
        'Logged Out',
        'You have been logged out successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    } catch (e) {
      print("Error during logout: ${e.toString()}");
      Get.snackbar(
        'Error',
        'Could not log out. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    }
  }
}
