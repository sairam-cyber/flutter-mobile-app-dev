import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = "https://mock-api.calleyacd.com/api";

  dynamic _handleResponse(http.Response response) {
    final responseBody = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return responseBody;
    } else {
      throw Exception(
          responseBody['message'] ?? 'An unknown error occurred. Full response: ${response.body}');
    }
  }

  // Corresponds to your "Register" API call
  Future<Map<String, dynamic>> register(
      String username, String email, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body:
          jsonEncode({'username': username, 'email': email, 'password': password}),
    );
    return _handleResponse(response);
  }

  // Corresponds to your "Login" API call (used after registration)
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response);
  }

  // Corresponds to your "Send OTP" API call
  Future<Map<String, dynamic>> sendOtp(String email) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/send-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );
    return _handleResponse(response);
  }

  // Corresponds to your "Verify OTP" API call
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/verify-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'otp': otp}),
    );
    return _handleResponse(response);
  }

  // --- ALREADY IMPLEMENTED ---
  // Gets the summary of all calling lists for a user
  Future<List<dynamic>> getLists(String userId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/list?userId=$userId'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load lists');
    }
  }

  // --- NEW METHOD ---
  // Gets the detailed contact information for a single calling list
  Future<Map<String, dynamic>> getListDetails(String listId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/list/$listId'),
      headers: {'Content-Type': 'application/json'},
    );
    return _handleResponse(response);
  }
}