
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  

   static Future<bool> createPost(String title, String content, String username) async {
    final baseUrl = dotenv.env['BASE_URL']!;
    final response = await http.post(
      Uri.parse("$baseUrl/posts"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title, "content": content,"username": username,}),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }
}
