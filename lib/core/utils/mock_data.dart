// lib/core/utils/mock_data.dart
import '../../features/product/models/product_model.dart';
import '../../features/home/models/banner_model.dart';
import '../../features/home/models/category_model.dart';
import '../../features/profile/models/order_model.dart';
import '../constants/app_constants.dart';

class MockData {
  // ─── Categories ────────────────────────────────────────────────────────────
  static List<CategoryModel> get categories => const [
        CategoryModel(id: 'all', name: 'All', emoji: '🛒', colorHex: '2E7D32'),
        CategoryModel(id: 'vegetables', name: 'Vegetables', emoji: '🥦', colorHex: '388E3C'),
        CategoryModel(id: 'fruits', name: 'Fruits', emoji: '🍎', colorHex: 'D32F2F'),
        CategoryModel(id: 'seeds', name: 'Seeds', emoji: '🌱', colorHex: '558B2F'),
        CategoryModel(id: 'fertilizers', name: 'Fertilizers', emoji: '🧴', colorHex: '1976D2'),
        CategoryModel(id: 'tools', name: 'Tools', emoji: '🔧', colorHex: '5D4037'),
        CategoryModel(id: 'dairy', name: 'Dairy', emoji: '🥛', colorHex: '0288D1'),
        CategoryModel(id: 'grains', name: 'Grains', emoji: '🌾', colorHex: 'F57F17'),
        CategoryModel(id: 'herbs', name: 'Herbs', emoji: '🌿', colorHex: '00695C'),
        CategoryModel(id: 'organic', name: 'Organic', emoji: '🌻', colorHex: 'F9A825'),
      ];

  // ─── Banners ────────────────────────────────────────────────────────────────
  static List<BannerModel> get banners => [
        BannerModel(
          id: 'b1',
          title: 'Fresh Organic Vegetables',
          subtitle: 'Up to 30% off on seasonal produce',
          imageUrl: '${AppConstants.productImageBase}/farm1/800/350',
          accentColorHex: '2E7D32',
          actionLabel: 'Shop Now',
          actionRoute: '/products',
        ),
        BannerModel(
          id: 'b2',
          title: 'Premium Seeds Collection',
          subtitle: 'Grow your own garden this season',
          imageUrl: '${AppConstants.productImageBase}/seed1/800/350',
          accentColorHex: '558B2F',
          actionLabel: 'Explore',
          actionRoute: '/products',
        ),
        BannerModel(
          id: 'b3',
          title: 'Farm Fresh Dairy',
          subtitle: 'Delivered within 4 hours of milking',
          imageUrl: '${AppConstants.productImageBase}/dairy1/800/350',
          accentColorHex: '0288D1',
          actionLabel: 'Order Now',
          actionRoute: '/products',
        ),
        BannerModel(
          id: 'b4',
          title: 'Smart Farming Tools',
          subtitle: 'Professional grade, farmer price',
          imageUrl: '${AppConstants.productImageBase}/tool1/800/350',
          accentColorHex: 'FF6F00',
          actionLabel: 'View All',
          actionRoute: '/products',
        ),
      ];

  // ─── Products ───────────────────────────────────────────────────────────────
  static List<ProductModel> get products => [
        _product('p01', 'Organic Tomatoes', 'vegetables', 89, 120, 4.8, 342,
            'Fresh organic tomatoes grown without pesticides. Rich in lycopene and antioxidants. Perfect for salads, curries, and juices.',
            '1 kg', true, isFeatured: true),
        _product('p02', 'Baby Spinach', 'vegetables', 45, 60, 4.7, 218,
            'Tender baby spinach leaves, harvested fresh daily. Packed with iron, vitamins A, C, and K. Ready to eat after washing.',
            '250 g', true, isFeatured: true),
        _product('p03', 'Alphonso Mangoes', 'fruits', 349, 450, 4.9, 521,
            'Premium Alphonso mangoes from Ratnagiri. The king of mangoes with rich aroma, golden skin, and zero fibre sweet pulp.',
            '1 kg (4-5 pcs)', true, isFeatured: true),
        _product('p04', 'Green Chilli Seeds', 'seeds', 120, 150, 4.5, 89,
            'High yield green chilli seeds. Germination rate 90%+. Suitable for home gardens and commercial cultivation.',
            '50 g packet', true),
        _product('p05', 'Bio NPK Fertilizer', 'fertilizers', 299, 399, 4.6, 156,
            '100% organic NPK bio-fertilizer. Improves soil health and crop yield. Safe for all vegetables and fruits.',
            '1 kg bag', true),
        _product('p06', 'Garden Trowel Set', 'tools', 449, 599, 4.4, 67,
            'Stainless steel garden trowel set with ergonomic grip. Rust resistant and durable. Includes 3 pieces.',
            'Set of 3', true),
        _product('p07', 'A2 Cow Ghee', 'dairy', 899, 1100, 4.8, 289,
            'Pure A2 Bilona ghee made from Gir cow milk. Hand-churned using traditional method. No additives or preservatives.',
            '500 ml glass jar', true, isFeatured: true),
        _product('p08', 'Basmati Rice', 'grains', 189, 240, 4.7, 445,
            'Extra long grain Basmati rice from Dehradun. Aged 2 years for perfect aroma. Fluffy, non-sticky texture.',
            '1 kg premium pack', true),
        _product('p09', 'Fresh Coriander', 'herbs', 25, 35, 4.5, 312,
            'Freshly harvested coriander bunch. Strong aroma, bright green leaves. Ideal for garnishing and chutneys.',
            '1 bunch (~100 g)', true),
        _product('p10', 'Organic Potatoes', 'vegetables', 55, 80, 4.6, 198,
            'Farm fresh organic potatoes. Clean, well-sized, and perfect for all cooking styles.',
            '1 kg', true),
        _product('p11', 'Dragon Fruit', 'fruits', 199, 249, 4.3, 78,
            'Exotic pink dragon fruit. Rich in vitamin C and antioxidants. Mildly sweet with beautiful appearance.',
            '400-500 g (1 pc)', false),
        _product('p12', 'Moringa Seeds', 'seeds', 85, 110, 4.7, 134,
            'Drumstick/Moringa seeds for planting. Fast growing. Drought resistant. Nutritious leaves and pods.',
            '25 g packet', true),
        _product('p13', 'Vermicompost', 'fertilizers', 199, 249, 4.8, 203,
            'Premium vermicompost made from organic waste. Improves soil structure and microbial activity. Best for home gardens.',
            '2 kg bag', true),
        _product('p14', 'Drip Irrigation Kit', 'tools', 1299, 1799, 4.5, 45,
            'Complete drip irrigation starter kit. Covers 50 sq ft. Water saving up to 70%. Easy DIY installation.',
            'Starter kit (50 sq ft)', true),
        _product('p15', 'Farm Fresh Milk', 'dairy', 62, 70, 4.9, 567,
            'Fresh pasteurized full cream milk from local farms. No added hormones. Delivered within 6 hours of pasteurization.',
            '500 ml', true, isFeatured: true),
        _product('p16', 'Organic Wheat Flour', 'grains', 129, 160, 4.6, 321,
            'Stone-ground whole wheat flour from organic farms. High in fibre and nutrients. Perfect for rotis and bread.',
            '1 kg pack', true),
        _product('p17', 'Turmeric Powder', 'herbs', 79, 100, 4.7, 412,
            'Pure organic turmeric powder. High curcumin content. Grown in Erode, Tamil Nadu. No artificial colors added.',
            '200 g pack', true),
        _product('p18', 'Capsicum Mix', 'vegetables', 115, 149, 4.5, 167,
            'Mix of red, yellow, and green capsicum. Crunchy, sweet, and colorful. Great for salads and stir fries.',
            '500 g mix (3 colors)', true),
        _product('p19', 'Strawberries', 'fruits', 159, 199, 4.6, 234,
            'Fresh plump strawberries from Mahabaleshwar. Sweet-tangy flavour. Rich in vitamin C. Handpicked fresh.',
            '250 g punnet', false),
        _product('p20', 'Organic Banana', 'fruits', 49, 65, 4.8, 389,
            'Organic Robusta bananas. Naturally ripened. Free from chemicals. High in potassium and energy.',
            '1 dozen (~500 g)', true),
      ];

  static ProductModel _product(
    String id,
    String name,
    String category,
    double price,
    double originalPrice,
    double rating,
    int reviewCount,
    String description,
    String unit,
    bool inStock, {
    bool isFeatured = false,
  }) {
    return ProductModel(
      id: id,
      name: name,
      category: category,
      price: price,
      originalPrice: originalPrice,
      rating: rating,
      reviewCount: reviewCount,
      description: description,
      unit: unit,
      inStock: inStock,
      isFeatured: isFeatured,
      imageUrls: [
        '${AppConstants.productImageBase}/$id/400/400',
        '${AppConstants.productImageBase}/${id}a/400/400',
        '${AppConstants.productImageBase}/${id}b/400/400',
      ],
      tags: [category, if (isFeatured) 'featured', if (originalPrice > price * 1.2) 'deal'],
      farmName: _farmName(id),
      farmLocation: _farmLocation(id),
      nutritionInfo: _nutritionInfo(category),
    );
  }

  static String _farmName(String id) {
    final farms = [
      'Green Valley Farm', 'Sunrise Organics', 'Nature\'s Bounty',
      'Pure Earth Farm', 'Golden Harvest', 'Hill Top Farms',
      'River Side Fields', 'Desi Kisan', 'Organic Haven', 'Farm Direct',
    ];
    return farms[id.hashCode % farms.length];
  }

  static String _farmLocation(String id) {
    final locations = [
      'Nashik, Maharashtra', 'Coimbatore, Tamil Nadu', 'Shimla, HP',
      'Ratnagiri, Maharashtra', 'Ooty, Tamil Nadu', 'Pune, Maharashtra',
      'Bengaluru, Karnataka', 'Hyderabad, Telangana', 'Kolkata, WB',
      'Lucknow, UP',
    ];
    return locations[id.hashCode % locations.length];
  }

  static Map<String, String> _nutritionInfo(String category) {
    switch (category) {
      case 'vegetables':
        return {'Calories': '25 kcal/100g', 'Protein': '1.8g', 'Fibre': '2.4g', 'Vitamin C': '28mg'};
      case 'fruits':
        return {'Calories': '60 kcal/100g', 'Sugar': '12g', 'Vitamin C': '35mg', 'Potassium': '195mg'};
      case 'dairy':
        return {'Calories': '65 kcal/100ml', 'Protein': '3.2g', 'Fat': '3.5g', 'Calcium': '120mg'};
      case 'grains':
        return {'Calories': '350 kcal/100g', 'Protein': '7g', 'Carbs': '75g', 'Fibre': '2.7g'};
      default:
        return {};
    }
  }

  // ─── Orders ─────────────────────────────────────────────────────────────────
  static List<OrderModel> get orders => [
        OrderModel(
          id: 'ORD-2024-001',
          date: DateTime(2024, 11, 28),
          status: OrderStatus.delivered,
          total: 547,
          itemCount: 4,
          items: ['Organic Tomatoes', 'Baby Spinach', 'A2 Cow Ghee'],
        ),
        OrderModel(
          id: 'ORD-2024-002',
          date: DateTime(2024, 12, 3),
          status: OrderStatus.shipped,
          total: 1248,
          itemCount: 3,
          items: ['Alphonso Mangoes', 'Strawberries', 'Dragon Fruit'],
        ),
        OrderModel(
          id: 'ORD-2024-003',
          date: DateTime(2024, 12, 10),
          status: OrderStatus.processing,
          total: 899,
          itemCount: 2,
          items: ['Drip Irrigation Kit', 'Garden Trowel Set'],
        ),
      ];

  // ─── Chatbot quick replies ───────────────────────────────────────────────────
  static List<String> get chatQuickReplies => [
        'Best vegetables in season?',
        'How to grow tomatoes?',
        'Fertilizer for my garden',
        'Track my order',
        'Organic certification?',
        'Delivery time?',
      ];
}
