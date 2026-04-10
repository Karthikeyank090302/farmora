// lib/features/profile/models/order_model.dart
enum OrderStatus { processing, shipped, delivered, cancelled }

class OrderModel {
  final String id;
  final DateTime date;
  final OrderStatus status;
  final double total;
  final int itemCount;
  final List<String> items;

  const OrderModel({
    required this.id,
    required this.date,
    required this.status,
    required this.total,
    required this.itemCount,
    required this.items,
  });

  String get statusLabel {
    switch (status) {
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get statusEmoji {
    switch (status) {
      case OrderStatus.processing:
        return '⏳';
      case OrderStatus.shipped:
        return '🚚';
      case OrderStatus.delivered:
        return '✅';
      case OrderStatus.cancelled:
        return '❌';
    }
  }
}
