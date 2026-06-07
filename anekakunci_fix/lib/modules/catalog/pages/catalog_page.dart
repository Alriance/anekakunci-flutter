import 'package:flutter/material.dart';

import '../../../core/models/part.dart';
import '../services/catalog_service.dart';
import '../cart/services/cart_service.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final CatalogService service = CatalogService();
  final CartService cart = CartService.instance;

  late Future<List<Part>> parts;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    parts = service.getParts();
  }

  Future<void> _refresh() async {
    setState(() {
      _loadData();
    });
  }

  // 🔥 FIX IMAGE URL
  String getImageUrl(String image) {
    final platform = Theme.of(context).platform;

    if (platform == TargetPlatform.android) {
      return "http://10.188.146.211:8080/public/parts/$image";
    } else {
      return "http://localhost:8080/public/parts/$image";
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Catalog"),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refresh),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Part>>(
          future: parts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Data kosong"));
            }

            final items = snapshot.data!;

            return GridView.builder(
              physics:
                  const AlwaysScrollableScrollPhysics(), // 🔥 penting biar refresh jalan
              padding: const EdgeInsets.all(10),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWeb ? 4 : 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: isWeb ? 0.8 : 0.65,
              ),
              itemBuilder: (context, index) {
                final part = items[index];

                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 🖼 IMAGE
                      Expanded(
                        flex: 3,
                        child: Image.network(
                          getImageUrl(part.gambar ?? ''),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(Icons.broken_image, size: 50),
                            );
                          },
                        ),
                      ),

                      // 📦 INFO
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                part.nama,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                part.hargaRupiah,
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const Spacer(),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.shopping_cart),
                                  label: const Text("Tambah"),
                                  onPressed: () {
                                    setState(() {
                                      cart.addItem(part);
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "${part.nama} ditambahkan ke cart",
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
