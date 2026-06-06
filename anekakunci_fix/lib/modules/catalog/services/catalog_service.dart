import 'dart:convert';

import '../../../core/network/api_client.dart';
import '../../../core/models/part.dart';

class CatalogService {
  Future<List<Part>> getParts() async {
    final response = await ApiClient.get("/parts");

    if (response.statusCode != 200) {
      throw Exception(
        "Gagal mengambil data parts: ${response.statusCode} - ${response.body}",
      );
    }

    final decoded = jsonDecode(response.body);

    // Pastikan response berupa LIST
    if (decoded is! List) {
      throw Exception(
        "Format API salah: harus List, tapi dapat ${decoded.runtimeType}",
      );
    }

    return decoded.map<Part>((json) => Part.fromJson(json)).toList();
  }
}
