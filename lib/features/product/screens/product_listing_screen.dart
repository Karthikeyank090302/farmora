// lib/features/product/screens/product_listing_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/mock_data.dart';
import '../../../widgets/product_card.dart';
import '../../../widgets/shimmer_widgets.dart';
import '../../home/widgets/category_chip.dart';

class ProductListingScreen extends ConsumerStatefulWidget {
  final String category;

  const ProductListingScreen({super.key, this.category = 'All'});

  @override
  ConsumerState<ProductListingScreen> createState() =>
      _ProductListingScreenState();
}

class _ProductListingScreenState extends ConsumerState<ProductListingScreen> {
  final _searchCtrl = TextEditingController();
  String _sortBy = 'relevance';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FilterSheet(
        currentSort: _sortBy,
        onSortChanged: (v) => setState(() => _sortBy = v),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredAsync = ref.watch(filteredProductsProvider);
    final theme  = Theme.of(context);
    final isDark = ref.watch(themeProvider);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── App Bar ─────────────────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor:
                isDark ? AppColors.darkBackground : AppColors.background,
            title: Text('Products', style: theme.textTheme.displaySmall),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(108),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            onChanged: (v) => ref
                                .read(searchQueryProvider.notifier)
                                .state = v,
                            decoration: InputDecoration(
                              hintText: 'Search products...',
                              prefixIcon: const Icon(Icons.search_rounded,
                                  size: 20,
                                  color: AppColors.textSecondary),
                              suffixIcon: _searchCtrl.text.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(
                                          Icons.close_rounded, size: 18),
                                      onPressed: () {
                                        _searchCtrl.clear();
                                        ref
                                            .read(searchQueryProvider.notifier)
                                            .state = '';
                                      },
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        GestureDetector(
                          onTap: _showFilterSheet,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.md),
                            ),
                            child: const Icon(Icons.tune_rounded,
                                color: Colors.white, size: 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Category chips
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs),
                      itemCount: MockData.categories.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: AppSpacing.xs),
                      itemBuilder: (_, i) =>
                          CategoryChip(category: MockData.categories[i]),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Results count ────────────────────────────────────────
          filteredAsync.when(
            loading: () =>
                const SliverToBoxAdapter(child: SizedBox.shrink()),
            error: (_, __) =>
                const SliverToBoxAdapter(child: SizedBox.shrink()),
            data: (products) => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                child: Text(
                  '${products.length} products found',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),

          // ── Products Grid ────────────────────────────────────────
          filteredAsync.when(
            loading: () => SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio: 0.68,
                children:
                    List.generate(6, (_) => const ProductCardShimmer()),
              ),
            ),
            error: (e, _) => SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    children: [
                      const Icon(Icons.error_outline,
                          size: 48, color: AppColors.textSecondary),
                      const SizedBox(height: AppSpacing.md),
                      Text('Something went wrong',
                          style: theme.textTheme.bodyLarge),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(
                        onPressed: () => ref.invalidate(productsProvider),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            data: (products) {
              // Sort
              final sorted = [...products];
              switch (_sortBy) {
                case 'price_low':
                  sorted.sort((a, b) => a.price.compareTo(b.price));
                case 'price_high':
                  sorted.sort((a, b) => b.price.compareTo(a.price));
                case 'rating':
                  sorted.sort((a, b) => b.rating.compareTo(a.rating));
                case 'discount':
                  sorted.sort((a, b) =>
                      b.discountPercent.compareTo(a.discountPercent));
              }

              if (sorted.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        children: [
                          const Text('🌱',
                              style: TextStyle(fontSize: 56)),
                          const SizedBox(height: AppSpacing.md),
                          Text('No products found',
                              style: theme.textTheme.headlineSmall),
                          const SizedBox(height: AppSpacing.xs),
                          Text('Try a different search or category',
                              style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md),
                sliver: SliverGrid.builder(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppSpacing.sm,
                    mainAxisSpacing: AppSpacing.sm,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: sorted.length,
                  itemBuilder: (ctx, i) => ProductCard(
                    product: sorted[i],
                    onTap: () => Navigator.of(ctx).pushNamed(
                      '/product-detail',
                      arguments: {'id': sorted[i].id},
                    ),
                  ),
                ),
              );
            },
          ),

          const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.xxl + 20)),
        ],
      ),
    );
  }
}

// ── Filter / Sort Bottom Sheet ────────────────────────────────────────────────
class _FilterSheet extends StatefulWidget {
  final String currentSort;
  final ValueChanged<String> onSortChanged;

  const _FilterSheet(
      {required this.currentSort, required this.onSortChanged});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late String _sort;
  RangeValues _priceRange = const RangeValues(0, 2000);
  double _minRating = 0;

  @override
  void initState() {
    super.initState();
    _sort = widget.currentSort;
  }

  @override
  Widget build(BuildContext context) {
    final theme  = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: AppSpacing.sm),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Text('Filter & Sort',
                          style: theme.textTheme.headlineMedium),
                      const Spacer(),
                      TextButton(
                        onPressed: () => setState(() {
                          _sort = 'relevance';
                          _priceRange = const RangeValues(0, 2000);
                          _minRating = 0;
                        }),
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Sort By
                  Text('Sort By', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      _SortChip(label: 'Relevance',         value: 'relevance',  selected: _sort, onTap: (v) => setState(() => _sort = v)),
                      _SortChip(label: 'Price: Low → High', value: 'price_low',  selected: _sort, onTap: (v) => setState(() => _sort = v)),
                      _SortChip(label: 'Price: High → Low', value: 'price_high', selected: _sort, onTap: (v) => setState(() => _sort = v)),
                      _SortChip(label: 'Top Rated',         value: 'rating',     selected: _sort, onTap: (v) => setState(() => _sort = v)),
                      _SortChip(label: 'Best Discount',     value: 'discount',   selected: _sort, onTap: (v) => setState(() => _sort = v)),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Price Range
                  Row(
                    children: [
                      Text('Price Range', style: theme.textTheme.titleMedium),
                      const Spacer(),
                      Text(
                        '₹${_priceRange.start.round()} – ₹${_priceRange.end.round()}',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  RangeSlider(
                    values: _priceRange,
                    min: 0, max: 2000, divisions: 40,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.border,
                    onChanged: (v) => setState(() => _priceRange = v),
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Min Rating
                  Row(
                    children: [
                      Text('Min Rating', style: theme.textTheme.titleMedium),
                      const Spacer(),
                      Row(children: [
                        const Icon(Icons.star_rounded,
                            size: 14, color: Color(0xFFFFC107)),
                        Text(
                          _minRating == 0
                              ? 'Any'
                              : _minRating.toStringAsFixed(1),
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600),
                        ),
                      ]),
                    ],
                  ),
                  Slider(
                    value: _minRating, min: 0, max: 5, divisions: 10,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.border,
                    onChanged: (v) => setState(() => _minRating = v),
                  ),

                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onSortChanged(_sort);
                        Navigator.pop(context);
                      },
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;
  final String value;
  final String selected;
  final ValueChanged<String> onTap;

  const _SortChip({
    required this.label, required this.value,
    required this.selected, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selected == value;
    return GestureDetector(
      onTap: () => onTap(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySurface : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
