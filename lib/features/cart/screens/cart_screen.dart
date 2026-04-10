// lib/features/cart/screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/constants/app_constants.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item_model.dart';
import '../../../widgets/shimmer_widgets.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final cartTotal = ref.watch(cartTotalProvider);
    final isDark = ref.watch(themeProvider);
    final theme = Theme.of(context);

    final deliveryFee = cartTotal >= 299 ? 0.0 : 49.0;
    final grandTotal = cartTotal + deliveryFee;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        backgroundColor:
            isDark ? AppColors.darkBackground : AppColors.background,
        title: Text(AppStrings.myCart, style: theme.textTheme.displaySmall),
        actions: [
          if (cartItems.isNotEmpty)
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Clear Cart?'),
                    content: const Text(
                        'Are you sure you want to remove all items?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          ref.read(cartProvider.notifier).clear();
                          Navigator.pop(context);
                        },
                        style: TextButton.styleFrom(
                            foregroundColor: AppColors.error),
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Clear All',
                style: TextStyle(color: AppColors.error),
              ),
            ),
        ],
      ),
      body: cartItems.isEmpty
          ? _EmptyCart()
          : Column(
              children: [
                // ── Cart Items ─────────────────────────────────────
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    physics: const BouncingScrollPhysics(),
                    itemCount: cartItems.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (ctx, i) =>
                        _CartItemTile(item: cartItems[i]),
                  ),
                ),

                // ── Price Summary ─────────────────────────────────
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppRadius.xl),
                    ),
                    boxShadow: isDark ? null : AppShadows.card,
                  ),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: SafeArea(
                    child: Column(
                      children: [
                        // Delivery info chip
                        if (cartTotal < 299)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.xs,
                            ),
                            margin: const EdgeInsets.only(
                                bottom: AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: AppColors.accentSurface,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.local_shipping_outlined,
                                    size: 14, color: AppColors.accent),
                                const SizedBox(width: AppSpacing.xs),
                                Expanded(
                                  child: Text(
                                    'Add ₹${(299 - cartTotal).toStringAsFixed(0)} more for free delivery',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Price rows
                        _PriceRow(
                          label:
                              'Subtotal (${cartItems.fold(0, (s, i) => s + i.quantity)} items)',
                          value: '₹${cartTotal.toStringAsFixed(0)}',
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        _PriceRow(
                          label: 'Delivery Fee',
                          value: deliveryFee == 0
                              ? 'FREE'
                              : '₹${deliveryFee.toStringAsFixed(0)}',
                          valueColor: deliveryFee == 0
                              ? AppColors.success
                              : null,
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: AppSpacing.sm),
                          child: Divider(),
                        ),
                        _PriceRow(
                          label: 'Total',
                          value: '₹${grandTotal.toStringAsFixed(0)}',
                          isTotal: true,
                        ),
                        const SizedBox(height: AppSpacing.md),

                        // Checkout button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      '🎉 Order placed successfully! (Mock)'),
                                  backgroundColor: AppColors.success,
                                ),
                              );
                              Future.delayed(
                                const Duration(seconds: 1),
                                () => ref.read(cartProvider.notifier).clear(),
                              );
                            },
                            icon: const Icon(Icons.payment_rounded, size: 18),
                            label: Text(
                              '${AppStrings.checkout} • ₹${grandTotal.toStringAsFixed(0)}',
                            ),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _CartItemTile extends ConsumerWidget {
  final CartItemModel item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: CachedNetworkImage(
              imageUrl: item.product.primaryImage,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              placeholder: (_, __) => const ShimmerBox(
                width: 72,
                height: 72,
                radius: 0,
              ),
              errorWidget: (_, __, ___) => Container(
                width: 72,
                height: 72,
                color: AppColors.primarySurface,
                child: const Icon(Icons.eco_outlined,
                    color: AppColors.primary, size: 28),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  item.product.unit,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '₹${item.product.price.toStringAsFixed(0)} each',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Quantity stepper + price
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${item.subtotal.toStringAsFixed(0)}',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  _StepperBtn(
                    icon: item.quantity == 1
                        ? Icons.delete_outline_rounded
                        : Icons.remove_rounded,
                    color: item.quantity == 1
                        ? AppColors.error
                        : AppColors.textSecondary,
                    onTap: () => ref
                        .read(cartProvider.notifier)
                        .decrementQuantity(item.product.id),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm),
                    child: Text(
                      '${item.quantity}',
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  _StepperBtn(
                    icon: Icons.add_rounded,
                    color: AppColors.primary,
                    onTap: () => ref
                        .read(cartProvider.notifier)
                        .incrementQuantity(item.product.id),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepperBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _StepperBtn(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: color.withOpacity(0.4)),
          borderRadius: BorderRadius.circular(AppRadius.xs),
        ),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;
  final Color? valueColor;

  const _PriceRow({
    required this.label,
    required this.value,
    this.isTotal = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Text(
          label,
          style: isTotal
              ? theme.textTheme.titleLarge
              : theme.textTheme.bodyMedium,
        ),
        const Spacer(),
        Text(
          value,
          style: isTotal
              ? theme.textTheme.headlineMedium
                  ?.copyWith(color: AppColors.primary)
              : theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
        ),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🛒', style: TextStyle(fontSize: 72)),
          const SizedBox(height: AppSpacing.md),
          Text(AppStrings.emptyCart, style: theme.textTheme.headlineLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Add fresh farm products to get started',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xl),
          Consumer(
            builder: (ctx, ref, _) => ElevatedButton.icon(
              onPressed: () =>
                  ref.read(bottomNavIndexProvider.notifier).state = 1,
              icon: const Icon(Icons.shopping_basket_outlined),
              label: const Text('Browse Products'),
            ),
          ),
        ],
      ),
    );
  }
}
