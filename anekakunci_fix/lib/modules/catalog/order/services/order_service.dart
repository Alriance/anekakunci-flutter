import '../../../../core/network/api_client.dart';

class OrderService {
  Future<void> checkout({
    required String customerName,
    required int totalHarga,
  }) async {
    final response = await ApiClient.post("/orders", {
      "customerName": customerName,
      "totalHarga": totalHarga,
    });

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(
        "Checkout gagal: ${response.statusCode} - ${response.body}",
      );
    }
  }
}
