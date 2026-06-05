import '../../../core/config/api_config.dart';
import '../../../core/network/api_client.dart';

class OrderService {
  Future<bool> checkout({
    required String customerName,
    required int totalHarga,
  }) async {
    final response = await ApiClient.post(ApiConfig.order, {
      "customerName": customerName,
      "totalHarga": totalHarga,
    });

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    throw Exception(
      "Checkout gagal: ${response.statusCode} - ${response.body}",
    );
  }
}
