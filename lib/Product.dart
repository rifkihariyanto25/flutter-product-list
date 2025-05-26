class Product {
  final int id;
  final String name;
  final int price;
  final String? imagePath;  // Tambahkan jika ada field image_path

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.imagePath,
  });

  // Factory constructor untuk membuat Product dari JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: json['price'] as int,
      imagePath: json['image_path'] as String?,
    );
  }

  // Method untuk convert Product ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image_path': imagePath,
    };
  }
}