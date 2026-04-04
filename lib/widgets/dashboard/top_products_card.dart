import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class TopProductsCard extends StatelessWidget {
  const TopProductsCard({super.key});

  static const _products = [
    _Product('Tomato', 440, 440),
    _Product('Carrot', 310, 440),
    _Product('Onion', 270, 440),
    _Product('Spinach', 190, 440),
    _Product('Potato', 140, 440),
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
              const Text('Top selling products',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              Text('This month',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 16),
          ..._products.map((p) => _ProductBar(product: p)),
        ],
      ),
    );
  }
}

class _ProductBar extends StatelessWidget {
  final _Product product;
  const _ProductBar({super.key, required this.product});

  Color _barColor(double ratio) {
    if (ratio >= 0.8) return AppColors.primary;
    if (ratio >= 0.6) return AppColors.primaryLight;
    if (ratio >= 0.4) return const Color(0xFF66BB6A);
    return AppColors.secondary.withOpacity(0.6);
  }

  @override
  Widget build(BuildContext context) {
    final ratio = product.value / product.max;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Text(product.name,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOut,
                      width: constraints.maxWidth * ratio,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _barColor(ratio),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 44,
            child: Text('${product.value}kg',
                textAlign: TextAlign.right,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _Product {
  final String name;
  final int value;
  final int max;
  const _Product(this.name, this.value, this.max);
}
