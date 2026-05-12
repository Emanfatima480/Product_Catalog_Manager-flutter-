

class Product {
  
  final String? id;
  final String name;
  final double price;

  const Product({
    this.id,
    required this.name,
    required this.price,
  });

  // ── fromJson ──────────────────────────────────────────────
  // Convert from JSON for GET response bodies.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String?,
      name: json['name'] as String,
      // price may arrive as int or double — cast via num first.
      price: (json['price'] as num).toDouble(),
    );
  }

  // ── toJson ─────────────────────────────────────────────────
  // Convert to JSON for POST / PUT request bodies.
  
  Map<String, dynamic> toJson() => {
        'name': name,
        'price': price,
      };

  // ── copyWith ───────────────────────────────────────────────
  // Convenience helper used when updating a product in the list.
  Product copyWith({
    String? id,
    String? name,
    double? price,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
    );
  }

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}
