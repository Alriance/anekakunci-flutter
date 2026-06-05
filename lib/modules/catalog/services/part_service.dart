import 'dart:convert';

import '../../../core/network/api_client.dart';
import '../models/part.dart';

class PartService {
  Future<List<Part>> getAllPart() async {
    final response = await ApiClient.get('/parts');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => Part.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception(
      'Gagal mengambil data part. Status: ${response.statusCode}',
    );
  }
}
