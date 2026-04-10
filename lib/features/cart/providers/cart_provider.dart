// lib/features/cart/providers/cart_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item_model.dart';
import '../../product/models/product_model.dart';

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  CartNotifier() : super([]);

  void addItem(ProductModel product) {
    final idx = state.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      final updated = [...state];
      updated[idx] = CartItemModel(
        product: updated[idx].product,
        quantity: updated[idx].quantity + 1,
      );
      state = updated;
    } else {
      state = [...state, CartItemModel(product: product)];
    }
  }

  void removeItem(String productId) {
    state = state.where((e) => e.product.id != productId).toList();
  }

  void incrementQuantity(String productId) {
    state = [
      for (final item in state)
        if (item.product.id == productId)
          CartItemModel(product: item.product, quantity: item.quantity + 1)
        else
          item,
    ];
  }

  void decrementQuantity(String productId) {
    final item = state.firstWhere((e) => e.product.id == productId);
    if (item.quantity <= 1) {
      removeItem(productId);
    } else {
      state = [
        for (final i in state)
          if (i.product.id == productId)
            CartItemModel(product: i.product, quantity: i.quantity - 1)
          else
            i,
      ];
    }
  }

  void clear() => state = [];

  bool contains(String productId) =>
      state.any((e) => e.product.id == productId);

  int quantityOf(String productId) {
    try {
      return state.firstWhere((e) => e.product.id == productId).quantity;
    } catch (_) {
      return 0;
    }
  }
}

final cartProvider =
    StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  return CartNotifier();
});

final cartCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).fold(0, (sum, item) => sum + item.quantity);
});

final cartTotalProvider = Provider<double>((ref) {
  return ref.watch(cartProvider).fold(0, (sum, item) => sum + item.subtotal);
});
