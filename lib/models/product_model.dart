class ProductModel {
  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final String imageUrl;
  final bool isPopular;
  final bool isAvailable;
  final double rating;
  final int totalSold;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isPopular = false,
    this.isAvailable = true,
    this.rating = 4.8,
    this.totalSold = 0,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map, String id) {
    return ProductModel(
      id: id,
      name: map['name'] ?? map['name '] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      imageUrl: map['imageUrl'] ?? '',
      isPopular: map['isPopular'] ?? false,
      isAvailable: map['isAvailable'] ?? true,
      rating: (map['rating'] ?? 4.8).toDouble(),
      totalSold: (map['totalSold'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'isPopular': isPopular,
      'isAvailable': isAvailable,
      'rating': rating,
      'totalSold': totalSold,
    };
  }
}