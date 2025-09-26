import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.84.107.84:8000"; 
  // use http://127.0.0.1:8000 for web
  // use your PC’s IP (like http://192.168.1.100:8000) for physical device

  static Future<String> sendQuery(String message) async {
    final url = Uri.parse("$baseUrl/chat/");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"query": message}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["reply"] ?? "No reply from server";
    } else {
      throw Exception("Failed: ${response.body}");
    }
  }
}
