// lib/features/home/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/mock_data.dart';
import '../../../widgets/product_card.dart';
import '../../../widgets/shimmer_widgets.dart';
import '../../chatbot/screens/chatbot_screen.dart';
import '../widgets/home_banner.dart';
import '../widgets/category_chip.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _pageController  = PageController();
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark        = ref.watch(themeProvider);
    final productsAsync = ref.watch(productsProvider);
    final theme         = Theme.of(context);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      floatingActionButton: _ChatbotFab(),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          ref.invalidate(productsProvider);
          await Future.delayed(const Duration(milliseconds: 800));
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ── App Bar ───────────────────────────────────────────
            SliverAppBar(
              floating: true,
              snap: true,
              backgroundColor:
                  isDark ? AppColors.darkBackground : AppColors.background,
              elevation: 0,
              title: Row(
                children: [
                  Text(
                    '🌿 Farmora',
                    style: theme.textTheme.displaySmall
                        ?.copyWith(color: AppColors.primary),
                  ),
                  const Spacer(),
                  _NotificationButton(),
                ],
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(56),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md, 0, AppSpacing.md, AppSpacing.sm),
                  child: _SearchBar(controller: _searchController),
                ),
              ),
            ),

            // ── Delivery location ─────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                child: Row(children: [
                  const Icon(Icons.location_on_rounded,
                      size: 14, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(
                    'Deliver to: Coimbatore, Tamil Nadu',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded,
                      size: 14, color: AppColors.primary),
                ]),
              ),
            ),

            // ── Banner Carousel ───────────────────────────────────
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(
                    height: 170,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: MockData.banners.length,
                      itemBuilder: (_, i) =>
                          HomeBanner(banner: MockData.banners[i]),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: MockData.banners.length,
                    effect: const ExpandingDotsEffect(
                      dotHeight: 6,
                      dotWidth: 6,
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.border,
                      expansionFactor: 3,
                    ),
                  ),
                ],
              ),
            ),

            const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.md)),

            // ── Categories ────────────────────────────────────────
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md),
                    child: Text(AppStrings.categories,
                        style: theme.textTheme.headlineSmall),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md),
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

            const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.md)),

            // ── Stats Strip ───────────────────────────────────────
            const SliverToBoxAdapter(child: _StatsStrip()),

            const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.md)),

            // ── Featured Products header ───────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md),
                child: Row(
                  children: [
                    Text(AppStrings.featured,
                        style: theme.textTheme.headlineSmall),
                    const Spacer(),
                    TextButton(
                      onPressed: () => ref
                          .read(bottomNavIndexProvider.notifier)
                          .state = 1,
                      child: const Text('See all'),
                    ),
                  ],
                ),
              ),
            ),

            // ── Featured Products grid ─────────────────────────────
            productsAsync.when(
              loading: () => SliverPadding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md),
                sliver: SliverGrid.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  childAspectRatio: 0.68,
                  children: List.generate(
                      4, (_) => const ProductCardShimmer()),
                ),
              ),
              error: (_, __) => const SliverToBoxAdapter(
                child: Center(child: Text('Failed to load products')),
              ),
              data: (products) {
                final featured =
                    products.where((p) => p.isFeatured).take(6).toList();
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
                    itemCount: featured.length,
                    itemBuilder: (ctx, i) => ProductCard(
                      product: featured[i],
                      onTap: () => Navigator.of(ctx).pushNamed(
                        '/product-detail',
                        arguments: {'id': featured[i].id},
                      ),
                    ),
                  ),
                );
              },
            ),

            const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.xxl)),
          ],
        ),
      ),
    );
  }
}

// ── Search Bar ────────────────────────────────────────────────────────────────
class _SearchBar extends ConsumerWidget {
  final TextEditingController controller;
  const _SearchBar({required this.controller});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TextField(
      controller: controller,
      onChanged: (v) => ref.read(searchQueryProvider.notifier).state = v,
      decoration: InputDecoration(
        hintText: AppStrings.searchHint,
        prefixIcon: const Icon(Icons.search_rounded,
            color: AppColors.textSecondary, size: 20),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: () {
                  controller.clear();
                  ref.read(searchQueryProvider.notifier).state = '';
                },
              )
            : const Icon(Icons.tune_rounded,
                color: AppColors.primary, size: 20),
      ),
    );
  }
}

// ── Notification Button ───────────────────────────────────────────────────────
class _NotificationButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
        Positioned(
          top: 8, right: 8,
          child: Container(
            width: 8, height: 8,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Stats Strip ───────────────────────────────────────────────────────────────
class _StatsStrip extends StatelessWidget {
  const _StatsStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(value: '500+',  label: 'Products'),
          _VSep(),
          _StatItem(value: '50+',   label: 'Farms'),
          _VSep(),
          _StatItem(value: '4 hr',  label: 'Delivery'),
          _VSep(),
          _StatItem(value: '4.8 ★', label: 'Rating'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700)),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ],
    );
  }
}

class _VSep extends StatelessWidget {
  const _VSep();

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 28, color: Colors.white30);
}

// ── Chatbot FAB ───────────────────────────────────────────────────────────────
class _ChatbotFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const ChatbotScreen(),
          transitionsBuilder: (_, a, __, child) => SlideTransition(
            position: Tween(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(a),
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 350),
        ),
      ),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      icon: const Text('🤖', style: TextStyle(fontSize: 18)),
      label: const Text(
        'Krishi AI',
        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
      ),
      elevation: 4,
    );
  }
}
