import 'package:flutter/material.dart';
import '../models/part.dart';

class CatalogPage extends StatelessWidget {
  final List<Part> parts;

  const CatalogPage({super.key, required this.parts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Catalog")),
      body: parts.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: parts.length,
              itemBuilder: (context, index) {
                final part = parts[index];

                return ListTile(
                  title: Text(part.nama),
                  subtitle: Text(part.hargaRupiah),
                );
              },
            ),
    );
  }
}
