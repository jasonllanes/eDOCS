import '../api/auth.api.dart';
import '../models/auth_token.model.dart';
import '../models/user.model.dart';
import '../services/token_storage.dart';

class AuthRepository {
  final AuthApiService _apiService = AuthApiService();

  // Login user and store token
  Future<bool> login(String email, String password) async {
    try {
      final AuthToken authToken = await _apiService.login(email, password);
      return await TokenStorage.saveToken(authToken.token);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // Register a new user
  Future<User> signup(
    String email,
    String firstName,
    String lastName,
    String password, {
    String? designation,
    int accLvl = 3,
  }) async {
    try {
      final user = User(
        email: email,
        firstName: firstName,
        lastName: lastName,
        designation: designation ?? '',
        accLvl: accLvl,
      );

      return await _apiService.signup(user, password);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Get current user profile
  Future<User?> getCurrentUser() async {
    try {
      final token = await TokenStorage.getToken();

      if (token == null) {
        return null;
      }

      return await _apiService.getCurrentUser(token);
    } catch (e) {
      throw Exception('Failed to get user profile: $e');
    }
  }

  // Update user profile
  Future<User> updateProfile(User user) async {
    try {
      final token = await TokenStorage.getToken();

      if (token == null) {
        throw Exception('User not authenticated');
      }

      return await _apiService.updateProfile(token, user);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    return await TokenStorage.hasToken();
  }

  // Logout user
  Future<bool> logout() async {
    return await TokenStorage.clearToken();
  }

  // Get current auth token
  Future<String?> getToken() async {
    return await TokenStorage.getToken();
  }
}
