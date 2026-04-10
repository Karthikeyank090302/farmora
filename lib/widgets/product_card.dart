// lib/widgets/product_card.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_theme.dart';
import '../features/product/models/product_model.dart';
import '../features/cart/providers/cart_provider.dart';
import '../core/providers/app_providers.dart';
import 'shimmer_widgets.dart';

class ProductCard extends ConsumerWidget {
  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWishlisted = ref.watch(
      wishlistProvider.select((w) => w.contains(product.id)),
    );
    final inCart = ref.watch(
      cartProvider.select((c) => c.any((e) => e.product.id == product.id)),
    );
    final theme  = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.border,
          ),
          boxShadow: isDark ? null : AppShadows.soft,
        ),
        // ── Use Column inside a fixed-height parent via LayoutBuilder ──
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            // ── Image (fixed smaller height to avoid overflow) ─────────
            _ProductImage(
              imageUrl: product.primaryImage,
              isWishlisted: isWishlisted,
              hasDiscount: product.hasDiscount,
              discountLabel: product.discountLabel,
              inStock: product.inStock,
              onWishlist: () =>
                  ref.read(wishlistProvider.notifier).toggle(product.id),
            ),

            // ── Info section (flex to fill remaining space) ────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.sm,
                  AppSpacing.xs,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Name + unit
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontSize: 13,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1),
                        Text(
                          product.unit,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),

                    // Rating
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 12,
                          color: Color(0xFFFFC107),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          ' (${product.reviewCount})',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),

                    // Price + Add to cart button
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '₹${product.price.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                              if (product.hasDiscount)
                                Text(
                                  '₹${product.originalPrice.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    decoration: TextDecoration.lineThrough,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        _AddToCartButton(
                          product: product,
                          inCart: inCart,
                          onAdd: () {
                            if (product.inStock) {
                              ref.read(cartProvider.notifier).addItem(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('${product.name} added to cart'),
                                  duration: const Duration(seconds: 1),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Product Image ─────────────────────────────────────────────────────────────
class _ProductImage extends StatelessWidget {
  final String imageUrl;
  final bool isWishlisted;
  final bool hasDiscount;
  final String discountLabel;
  final bool inStock;
  final VoidCallback onWishlist;

  const _ProductImage({
    required this.imageUrl,
    required this.isWishlisted,
    required this.hasDiscount,
    required this.discountLabel,
    required this.inStock,
    required this.onWishlist,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.md),
          ),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            height: 120,                    // ← reduced from 140 to 120
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (_, __) => const ShimmerBox(
              width: double.infinity,
              height: 120,
              radius: 0,
            ),
            errorWidget: (_, __, ___) => Container(
              height: 120,
              color: AppColors.surfaceVariant,
              child: const Center(
                child: Icon(Icons.eco_outlined,
                    size: 36, color: AppColors.primary),
              ),
            ),
          ),
        ),

        // Out of stock overlay
        if (!inStock)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.md),
                ),
              ),
              child: const Center(
                child: Text(
                  'Out of Stock',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),

        // Discount badge
        if (hasDiscount && inStock)
          Positioned(
            top: AppSpacing.xs,
            left: AppSpacing.xs,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppRadius.xs),
              ),
              child: Text(
                discountLabel,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

        // Wishlist button
        Positioned(
          top: AppSpacing.xs,
          right: AppSpacing.xs,
          child: GestureDetector(
            onTap: onWishlist,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isWishlisted
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                size: 14,
                color: isWishlisted ? Colors.red : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Add to Cart Button ────────────────────────────────────────────────────────
class _AddToCartButton extends StatelessWidget {
  final ProductModel product;
  final bool inCart;
  final VoidCallback onAdd;

  const _AddToCartButton({
    required this.product,
    required this.inCart,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onAdd,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: inCart
              ? AppColors.primarySurface
              : (product.inStock
                  ? AppColors.primary
                  : AppColors.textDisabled),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(
          inCart ? Icons.check_rounded : Icons.add_rounded,
          color: inCart ? AppColors.primary : Colors.white,
          size: 16,
        ),
      ),
    );
  }
}
