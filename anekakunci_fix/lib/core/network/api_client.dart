import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class ApiClient {
  static Future<http.Response> get(String endpoint) async {
    final url = Uri.parse("${ApiConfig.baseUrl}$endpoint");

    return await http.get(url, headers: _headers());
  }

  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse("${ApiConfig.baseUrl}$endpoint");

    return await http.post(url, headers: _headers(), body: jsonEncode(body));
  }

  static Future<http.Response> put(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse("${ApiConfig.baseUrl}$endpoint");

    return await http.put(url, headers: _headers(), body: jsonEncode(body));
  }

  static Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse("${ApiConfig.baseUrl}$endpoint");

    return await http.delete(url, headers: _headers());
  }

  static Map<String, String> _headers() {
    return {"Content-Type": "application/json", "Accept": "application/json"};
  }
}
