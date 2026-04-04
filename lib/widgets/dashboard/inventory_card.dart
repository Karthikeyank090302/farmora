import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class InventoryCard extends StatelessWidget {
  const InventoryCard({super.key});

  static const _items = [
    _InventoryItem('Tomato', 80, 100),
    _InventoryItem('Carrot', 55, 100),
    _InventoryItem('Onion', 18, 100),
    _InventoryItem('Spinach', 12, 100),
    _InventoryItem('Mango', 70, 100),
    _InventoryItem('Potato', 9, 100),
  ];

  @override
  Widget build(BuildContext context) {
    final lowCount = _items.where((i) => i.isLow).length;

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
              const Text('Inventory',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              if (lowCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.warning_amber_rounded,
                          size: 11, color: AppColors.error),
                      const SizedBox(width: 3),
                      Text('$lowCount low',
                          style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.error)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          ..._items.map((item) => _InventoryRow(item: item)),
        ],
      ),
    );
  }
}

class _InventoryRow extends StatelessWidget {
  final _InventoryItem item;
  const _InventoryRow({super.key, required this.item});

  Color _barColor() {
    final ratio = item.stock / item.max;
    if (ratio <= 0.2) return AppColors.error;
    if (ratio <= 0.4) return AppColors.warning;
    return AppColors.primaryLight;
  }

  @override
  Widget build(BuildContext context) {
    final ratio = (item.stock / item.max).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(item.name,
                style: TextStyle(
                    fontSize: 12,
                    color: item.isLow
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontWeight: item.isLow
                        ? FontWeight.w600
                        : FontWeight.w400)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 5,
                    backgroundColor: AppColors.surfaceVariant,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(_barColor()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (item.isLow)
                  const Icon(Icons.warning_rounded,
                      size: 11, color: AppColors.error),
                const SizedBox(width: 2),
                Text('${item.stock} kg',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: item.isLow
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: item.isLow
                            ? AppColors.error
                            : AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InventoryItem {
  final String name;
  final int stock;
  final int max;
  bool get isLow => stock / max <= 0.2;
  const _InventoryItem(this.name, this.stock, this.max);
}
