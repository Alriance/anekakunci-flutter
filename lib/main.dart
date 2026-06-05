import 'package:flutter/material.dart';

import 'modules/catalog/models/part.dart';
import 'modules/catalog/pages/catalog_page.dart';
import 'modules/catalog/services/part_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CatalogLoaderPage(),
    );
  }
}

class CatalogLoaderPage extends StatefulWidget {
  const CatalogLoaderPage({super.key});

  @override
  State<CatalogLoaderPage> createState() => _CatalogLoaderPageState();
}

class _CatalogLoaderPageState extends State<CatalogLoaderPage> {
  final PartService _partService = PartService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Part>>(
      future: _partService.getAllPart(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Error: ${snapshot.error}')),
          );
        }

        final parts = snapshot.data ?? [];

        return CatalogPage(parts: parts);
      },
    );
  }
}
