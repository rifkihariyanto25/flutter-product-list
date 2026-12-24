/// One product as sent by laravel-product-api (`GET /api/product`).
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.imagePath,
  });

  final int id;
  final String name;
  final num price;
  final String? description;
  final String? imagePath;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['nama'] as String,
      // The column is a decimal: MySQL sends "75000.00", SQLite sends 75000.
      price: num.parse(json['harga'].toString()),
      description: json['deskripsi'] as String?,
      imagePath: json['image_path'] as String?,
    );
  }
}

/// Formats a price as rupiah, for example 75000 becomes "Rp75.000".
String formatRupiah(num price) {
  final parts = price.toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+$)'),
    (match) => '${match[1]}.',
  );
  return parts[1] == '00' ? 'Rp$whole' : 'Rp$whole,${parts[1]}';
}
