import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/user.model.dart';
import '../repositories/auth.repository.dart';

class AuthController extends GetxController {
  final AuthRepository _repository = AuthRepository();

  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  // Check if user is logged in
  Future<void> checkLoginStatus() async {
    isLoading.value = true;

    try {
      isLoggedIn.value = await _repository.isLoggedIn();

      if (isLoggedIn.value) {
        currentUser.value = await _repository.getCurrentUser();
      }
    } catch (e) {
      error.value = e.toString();
      isLoggedIn.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  // Login user
  Future<bool> login(String email, String password) async {
    isLoading.value = true;
    error.value = '';

    try {
      final success = await _repository.login(email, password);

      if (success) {
        isLoggedIn.value = true;
        currentUser.value = await _repository.getCurrentUser();
      }

      return success;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Register a new user
  Future<bool> signup(
    String email,
    String firstName,
    String lastName,
    String password, {
    String? designation,
  }) async {
    isLoading.value = true;
    error.value = '';

    try {
      await _repository.signup(
        email,
        firstName,
        lastName,
        password,
        designation: designation,
      );
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Logout user
  Future<void> logout() async {
    isLoading.value = true;

    try {
      await _repository.logout();
      isLoggedIn.value = false;
      currentUser.value = null;
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? project,
    String? designation,
    String? inital,
  }) async {
    isLoading.value = true;
    error.value = '';

    try {
      if (currentUser.value == null) {
        throw Exception('No user is logged in');
      }

      final updatedUser = currentUser.value!.copyWith(
        firstName: firstName,
        lastName: lastName,
        project: project,
        designation: designation,
        inital: inital,
      );

      final user = await _repository.updateProfile(updatedUser);
      currentUser.value = user;
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Get auth token
  Future<String?> getToken() async {
    return await _repository.getToken();
  }
}
