import 'package:flutter/material.dart';

import 'product_api.dart';
import 'product_list_page.dart';

void main() => runApp(ProductApp(api: ProductApi()));

class ProductApp extends StatelessWidget {
  const ProductApp({super.key, required this.api});

  final ProductApi api;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Produk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: ProductListPage(api: api),
    );
  }
}
