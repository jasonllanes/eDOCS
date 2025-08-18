import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import '../../app/config/environment.dart';
import '../models/auth_token.model.dart';
import '../models/user.model.dart';

class AuthApiService {
  final String _baseUrl = Environment.apiUrl;

  // Login user and get auth token
  Future<AuthToken> login(String email, String password) async {
    final url = Uri.parse('${_baseUrl}token/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return AuthToken.fromJson(data);
      } else {
        throw Exception(
          'Failed to login: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error during login: $e');
    }
  }

  // Register a new user
  Future<User> signup(User user, String password) async {
    final url = Uri.parse('${_baseUrl}users/');

    try {
      final userJson = user.toJson();
      userJson['password'] = password;

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(userJson),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        throw Exception(
          'Failed to signup: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error during signup: $e');
    }
  }

  // Get current user profile
  Future<User> getCurrentUser(String token) async {
    final url = Uri.parse('${_baseUrl}users/me/');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        throw Exception('Failed to get user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching user profile: $e');
    }
  }

  // Update user profile
  Future<User> updateProfile(String token, User user) async {
    if (user.id == null) {
      throw Exception('User ID cannot be null for update operation');
    }

    final url = Uri.parse('${_baseUrl}users/${user.id}/');

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token $token',
        },
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        throw Exception('Failed to update profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating profile: $e');
    }
  }
}
