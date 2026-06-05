import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class ApiClient {
  static Future<http.Response> get(String endpoint) async {
    return await http.get(
      Uri.parse("${ApiConfig.baseUrl}$endpoint"),
      headers: _headers(),
    );
  }

  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    return await http.post(
      Uri.parse("${ApiConfig.baseUrl}$endpoint"),
      headers: _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> put(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    return await http.put(
      Uri.parse("${ApiConfig.baseUrl}$endpoint"),
      headers: _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> delete(String endpoint) async {
    return await http.delete(
      Uri.parse("${ApiConfig.baseUrl}$endpoint"),
      headers: _headers(),
    );
  }

  static Map<String, String> _headers() {
    return {"Content-Type": "application/json", "Accept": "application/json"};
  }
}
