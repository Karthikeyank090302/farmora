import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class RecentOrdersCard extends StatelessWidget {
  const RecentOrdersCard({super.key});

  static const _orders = [
    _Order('Priya S.', 'Tomato 3kg · Carrot 1kg', '₹90', OrderStatus.delivered),
    _Order('Arun M.', 'Onion 5kg · Potato 2kg', '₹250', OrderStatus.transit),
    _Order('Meena R.', 'Spinach 2 bunches', '₹30', OrderStatus.pending),
    _Order('Kumar V.', 'Mango 2kg · Tomato 1kg', '₹195', OrderStatus.delivered),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider, width: 0.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent orders',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                    foregroundColor: AppColors.primaryLight,
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                child:
                    const Text('See all', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._orders.map((o) => _OrderTile(order: o)),
        ],
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  final _Order order;
  const _OrderTile({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final status = _statusData(order.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: status.iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.shopping_bag_outlined,
                size: 16, color: status.iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.buyerName,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 2),
                Text(order.items,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(order.price,
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              _StatusPill(label: status.label, bg: status.bg, fg: status.fg),
            ],
          ),
        ],
      ),
    );
  }

  _StatusConfig _statusData(OrderStatus s) {
    switch (s) {
      case OrderStatus.delivered:
        return _StatusConfig(
          label: 'Delivered',
          bg: AppColors.primarySurface,
          fg: AppColors.primaryLight,
          iconBg: AppColors.primarySurface,
          iconColor: AppColors.primaryLight,
        );
      case OrderStatus.transit:
        return _StatusConfig(
          label: 'In Transit',
          bg: const Color(0xFFE3F2FD),
          fg: const Color(0xFF1565C0),
          iconBg: const Color(0xFFE3F2FD),
          iconColor: const Color(0xFF1565C0),
        );
      case OrderStatus.pending:
        return _StatusConfig(
          label: 'Pending',
          bg: const Color(0xFFFFF8E1),
          fg: AppColors.warning,
          iconBg: const Color(0xFFFFF8E1),
          iconColor: AppColors.warning,
        );
    }
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const _StatusPill(
      {required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}

class _StatusConfig {
  final String label;
  final Color bg, fg, iconBg, iconColor;
  const _StatusConfig(
      {required this.label,
      required this.bg,
      required this.fg,
      required this.iconBg,
      required this.iconColor});
}

enum OrderStatus { delivered, transit, pending }

class _Order {
  final String buyerName, items, price;
  final OrderStatus status;
  const _Order(this.buyerName, this.items, this.price, this.status);
}
