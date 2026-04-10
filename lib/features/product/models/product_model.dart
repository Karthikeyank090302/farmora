// lib/features/product/models/product_model.dart
class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final double rating;
  final int reviewCount;
  final String description;
  final String unit;
  final bool inStock;
  final bool isFeatured;
  final List<String> imageUrls;
  final List<String> tags;
  final String farmName;
  final String farmLocation;
  final Map<String, String> nutritionInfo;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.unit,
    required this.inStock,
    required this.isFeatured,
    required this.imageUrls,
    required this.tags,
    required this.farmName,
    required this.farmLocation,
    required this.nutritionInfo,
  });

  double get discountPercent =>
      originalPrice > price ? ((originalPrice - price) / originalPrice * 100) : 0;

  bool get hasDiscount => originalPrice > price;

  String get discountLabel =>
      hasDiscount ? '${discountPercent.round()}% off' : '';

  String get primaryImage => imageUrls.isNotEmpty ? imageUrls.first : '';

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: (json['original_price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['review_count'] as int,
      description: json['description'] as String,
      unit: json['unit'] as String,
      inStock: json['in_stock'] as bool,
      isFeatured: json['is_featured'] as bool? ?? false,
      imageUrls: List<String>.from(json['image_urls'] as List),
      tags: List<String>.from(json['tags'] as List),
      farmName: json['farm_name'] as String,
      farmLocation: json['farm_location'] as String,
      nutritionInfo: Map<String, String>.from(json['nutrition_info'] as Map),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'price': price,
        'original_price': originalPrice,
        'rating': rating,
        'review_count': reviewCount,
        'description': description,
        'unit': unit,
        'in_stock': inStock,
        'is_featured': isFeatured,
        'image_urls': imageUrls,
        'tags': tags,
        'farm_name': farmName,
        'farm_location': farmLocation,
        'nutrition_info': nutritionInfo,
      };
}
