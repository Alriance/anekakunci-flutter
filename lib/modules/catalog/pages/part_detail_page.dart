import 'package:flutter/material.dart';
import '../models/part.dart';
import '../../cart/services/cart_service.dart';
import '../../cart/pages/cart_page.dart';

class PartDetailPage extends StatelessWidget {
  final Part part;

  const PartDetailPage({super.key, required this.part});

  static const String baseUrl = "http://10.188.146.211:8080";

  String getImageUrl() {
    if (part.gambar == null || part.gambar!.isEmpty) {
      return "";
    }

    if (part.gambar!.startsWith("http")) {
      return part.gambar!;
    }

    return "$baseUrl${part.gambar}";
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = getImageUrl();

    return Scaffold(
      appBar: AppBar(title: Text(part.nama)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 250,
                        child: Center(
                          child: Icon(Icons.broken_image, size: 80),
                        ),
                      );
                    },
                  )
                : const SizedBox(
                    height: 250,
                    child: Center(
                      child: Icon(Icons.image_not_supported, size: 80),
                    ),
                  ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    part.nama,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(part.hargaRupiah, style: const TextStyle(fontSize: 20)),

                  const SizedBox(height: 12),

                  Text(
                    "Stok: ${part.stok}",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    (part.deskripsi != null && part.deskripsi!.isNotEmpty)
                        ? part.deskripsi!
                        : "Tidak ada deskripsi",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text("Tambah ke Keranjang"),
                      onPressed: () {
                        CartService.instance.addItem(part);

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CartPage()),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
