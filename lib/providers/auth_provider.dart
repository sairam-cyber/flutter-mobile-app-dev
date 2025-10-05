import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../api/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  String? _token;
  String? _userId;
  String? _userName;
  String? _userEmail; // Added to store email

  // A public getter for the latest error message
  String? errorMessage;

  bool get isAuthenticated => _token != null;
  String? get userId => _userId;
  String? get userName => _userName;
  String? get userEmail => _userEmail;

  Future<bool> login(String email, String password) async {
    try {
      final response = await _apiService.login(email, password);
      _token = response['token'];
      _userId = response['user']['id'];
      _userName = response['user']['username'];
      _userEmail = response['user']['email']; // Store user email

      final prefs = await SharedPreferences.getInstance();
      final userData = jsonEncode({
        'token': _token,
        'userId': _userId,
        'userName': _userName,
        'userEmail': _userEmail, // Save email
      });
      await prefs.setString('userData', userData);
      
      notifyListeners();
      return true; // Return true on success
    } catch (error) {
      // Store the error message from the API service
      errorMessage = error.toString().replaceFirst('Exception: ', '');
      return false; // Return false on failure
    }
  }

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('userData')) {
      return false;
    }

    final extractedUserData = jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;
    _token = extractedUserData['token'];
    _userId = extractedUserData['userId'];
    _userName = extractedUserData['userName'];
    _userEmail = extractedUserData['userEmail']; // Load email
    
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _token = null;
    _userId = null;
    _userName = null;
    _userEmail = null;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    notifyListeners();
  }
}