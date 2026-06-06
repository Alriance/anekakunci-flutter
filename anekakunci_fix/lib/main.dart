import 'package:flutter/material.dart';

import 'modules/catalog/pages/catalog_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aneka Kunci',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CatalogPage(),
    );
  }
}
