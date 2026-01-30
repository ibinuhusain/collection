import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Replace with your actual website URL
  static const String baseUrl = 'https://yourwebsite.com/api'; // TODO: Update with your actual API endpoint
  
  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');
    
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to login: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> getAgentData(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('user_token');
    
    final url = Uri.parse('$baseUrl/agents/$userId');
    
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch agent data: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> syncAgentData(String userId, Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('user_token');
    
    final url = Uri.parse('$baseUrl/agents/$userId/sync');
    
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(data),
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to sync agent data: ${response.body}');
    }
  }

  Future<bool> checkConnectivity() async {
    try {
      final result = await http.get(Uri.parse('$baseUrl/ping'));
      return result.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}