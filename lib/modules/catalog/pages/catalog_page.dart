import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../models/part.dart';
import '../../../core/config/api_config.dart';

class CatalogPage extends StatelessWidget {
  final List<Part> parts;

  const CatalogPage({super.key, required this.parts});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final crossAxisCount = Responsive.getCrossAxisCount(width);
    final aspectRatio = Responsive.getChildAspectRatio(width);

    return Scaffold(
      appBar: AppBar(title: const Text("AnekaKunci Catalog")),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width > 1000 ? 24 : 8,
          vertical: 8,
        ),
        child: GridView.builder(
          itemCount: parts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: aspectRatio,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final part = parts[index];

            final imageUrl = (part.gambar != null && part.gambar!.isNotEmpty)
                ? "${ApiConfig.imageBaseUrl}/public/parts/${part.gambar}"
                : "";

            debugPrint("IMAGE URL = $imageUrl");

            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () {
                  // TODO: Detail Page
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, progress) {
                                  if (progress == null) {
                                    return child;
                                  }

                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  debugPrint("ERROR LOAD IMAGE: $imageUrl");
                                  debugPrint(error.toString());

                                  return const Center(
                                    child: Icon(Icons.broken_image, size: 40),
                                  );
                                },
                              )
                            : const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                ),
                              ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            part.nama,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Rp ${part.harga}",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
