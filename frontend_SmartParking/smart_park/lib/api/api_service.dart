import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_park/models/user.dart';

class ApiService {
  final String baseUrl = "http://10.0.2.2:5000/api";
  String? token;

  Map<String, String> get _headers => {
  'Content-Type': 'application/json',
  'Authorization': 'Bearer $token', // هكا السيرفر يقرا token
};


  // ---- REGISTER ----
  Future<void> register(String name, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/users/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode != 200) throw Exception(data['msg'] ?? 'Register failed');
    token = data['token'];
  }

  // ---- LOGIN ----
  Future<User> login(String email, String password) async {
  final res = await http.post(
    Uri.parse('$baseUrl/users/login'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'email': email, 'password': password}),
  );

  final data = jsonDecode(res.body);

  if (res.statusCode != 200) {
    throw Exception(data['msg'] ?? 'Login failed');
  }

  token = data['token'];

  // Retourner les infos utilisateur
  final userData = data['user']; // selon ton API
  return User.fromJson(userData);
}


  // ---- GET ALL SLOTS ----
  Future<List<Map<String, dynamic>>> getSlots() async {
    final url = Uri.parse("$baseUrl/slots");
    final res = await http.get(url, headers: _headers);
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Failed to fetch slots');
    }
  }

  /// Fetch free slots only
  Future<List<Map<String, dynamic>>> getFreeSlots() async {
    final url = Uri.parse("$baseUrl/slots/free");
    final res = await http.get(url, headers: _headers);
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Failed to fetch free slots');
    }
  }

  /// Get single slot
  Future<Map<String, dynamic>> getSlot(String slotId) async {
    final url = Uri.parse("$baseUrl/slots/$slotId");
    final res = await http.get(url, headers: _headers);
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Slot not found');
    }
  }

  /// Update slot status
  Future<void> updateSlot(String slotId, bool occupied) async {
    final url = Uri.parse("$baseUrl/slots/$slotId");
    final res = await http.put(url,
        headers: _headers, body: jsonEncode({"occupied": occupied}));
    if (res.statusCode != 200) {
      final body = jsonDecode(res.body);
      throw Exception(body['msg'] ?? 'Failed to update slot');
    }
  }

  /// Get latest statistics
  Future<Map<String, dynamic>> getStatistics() async {
    final url = Uri.parse("$baseUrl/statistics");
    final res = await http.get(url, headers: _headers);
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Failed to fetch statistics');
    }
  }
}
