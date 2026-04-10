// lib/core/providers/app_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/product/models/product_model.dart';
import '../utils/mock_data.dart';
import '../constants/app_constants.dart';

// ─── Theme ──────────────────────────────────────────────────────────────────
final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(false) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) state = prefs.getBool('dark_mode') ?? false;
  }

  Future<void> toggle() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', state);
  }
}

// ─── Bottom Nav ──────────────────────────────────────────────────────────────
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

// ─── Search ──────────────────────────────────────────────────────────────────
final searchQueryProvider = StateProvider<String>((ref) => '');

// ─── Selected Category ───────────────────────────────────────────────────────
final selectedCategoryProvider = StateProvider<String>((ref) => 'all');

// ─── Wishlist ────────────────────────────────────────────────────────────────
final wishlistProvider =
    StateNotifierProvider<WishlistNotifier, Set<String>>((ref) {
  return WishlistNotifier();
});

class WishlistNotifier extends StateNotifier<Set<String>> {
  WishlistNotifier() : super({});

  void toggle(String productId) {
    if (state.contains(productId)) {
      state = {...state}..remove(productId);
    } else {
      state = {...state, productId};
    }
  }

  bool isWishlisted(String productId) => state.contains(productId);
}

// ─── Products ─────────────────────────────────────────────────────────────────
final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  await Future.delayed(AppConstants.mockDelay);
  return MockData.products;
});

final filteredProductsProvider =
    Provider<AsyncValue<List<ProductModel>>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider);
  final productsAsync = ref.watch(productsProvider);

  return productsAsync.whenData((products) {
    var filtered = products;
    if (category != 'all') {
      filtered = filtered.where((p) => p.category == category).toList();
    }
    if (query.isNotEmpty) {
      final q = query.toLowerCase();
      filtered = filtered
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q) ||
              p.tags.any((t) => t.toLowerCase().contains(q)))
          .toList();
    }
    return filtered;
  });
});
