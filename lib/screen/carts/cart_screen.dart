import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> cartItems = [
    {
      "name": "Tomato",
      "price": 20,
      "quantity": 1,
      "unit": "kg",
      "image": "https://images.unsplash.com/photo-1546094096-0df4bcabd337?w=200&q=80",
    },
    {
      "name": "Carrot",
      "price": 30,
      "quantity": 2,
      "unit": "kg",
      "image": "https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=200&q=80",
    },
    {
      "name": "Spinach",
      "price": 15,
      "quantity": 1,
      "unit": "bunch",
      "image": "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=200&q=80",
    },
  ];

  double get subtotal =>
      cartItems.fold(0, (sum, item) => sum + item["price"] * item["quantity"]);

  double get deliveryFee => subtotal > 200 ? 0 : 30;
  double get total => subtotal + deliveryFee;

  void _removeItem(int index) {
    setState(() => cartItems.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item removed from cart'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Cart',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Colors.white)),
            Text('${cartItems.length} items',
                style: TextStyle(
                    fontSize: 12, color: Colors.white.withOpacity(0.8))),
          ],
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: cartItems.isEmpty
          ? _buildEmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) =>
                        _CartItem(
                          item: cartItems[index],
                          onRemove: () => _removeItem(index),
                          onIncrement: () =>
                              setState(() => cartItems[index]["quantity"]++),
                          onDecrement: () {
                            if (cartItems[index]["quantity"] > 1) {
                              setState(() => cartItems[index]["quantity"]--);
                            } else {
                              _removeItem(index);
                            }
                          },
                        ),
                  ),
                ),

                // ─── Order Summary ───────────────────────────────────
                Container(
                  padding: EdgeInsets.fromLTRB(
                      20, 20, 20, MediaQuery.of(context).padding.bottom + 20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 16,
                          offset: const Offset(0, -4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Free delivery banner
                      if (subtotal <= 200)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryLight,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: AppColors.secondary.withOpacity(0.4)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.local_shipping_outlined,
                                  color: AppColors.warning, size: 16),
                              const SizedBox(width: 8),
                              Text(
                                'Add ₹${(200 - subtotal).toStringAsFixed(0)} more for FREE delivery',
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.warning,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),

                      _SummaryRow('Subtotal', '₹${subtotal.toStringAsFixed(0)}'),
                      const SizedBox(height: 6),
                      _SummaryRow(
                        'Delivery',
                        deliveryFee == 0 ? 'FREE' : '₹${deliveryFee.toStringAsFixed(0)}',
                        valueColor:
                            deliveryFee == 0 ? AppColors.success : null,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(color: AppColors.divider),
                      ),
                      _SummaryRow(
                        'Total',
                        '₹${total.toStringAsFixed(0)}',
                        bold: true,
                        fontSize: 17,
                      ),
                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    const Text('Proceeding to Checkout...'),
                                backgroundColor: AppColors.success,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.shopping_bag_outlined,
                              size: 20),
                          label: Text(
                              'Checkout  ·  ₹${total.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 72, color: AppColors.grey400),
          const SizedBox(height: 16),
          const Text('Your cart is empty',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          const Text('Add some fresh products!',
              style:
                  TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12))),
            child: const Text('Browse Products',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  final Map item;
  final VoidCallback onRemove;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _CartItem({
    required this.item,
    required this.onRemove,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item["name"]),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded,
            color: Colors.white, size: 24),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item["image"],
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 64,
                  height: 64,
                  color: AppColors.primarySurface,
                  child: const Icon(Icons.eco_rounded,
                      color: AppColors.primaryLight),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item["name"],
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: AppColors.textPrimary)),
                  const SizedBox(height: 3),
                  Text(
                      '₹${item["price"]} / ${item["unit"] ?? "kg"}',
                      style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  Text(
                    'Subtotal: ₹${item["price"] * item["quantity"]}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary),
                  ),
                ],
              ),
            ),

            // Quantity controls
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _SmallQtyBtn(
                      icon: Icons.remove_rounded, onTap: onDecrement),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('${item["quantity"]}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                  ),
                  _SmallQtyBtn(
                      icon: Icons.add_rounded, onTap: onIncrement),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallQtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SmallQtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 14),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final double fontSize;
  final Color? valueColor;

  const _SummaryRow(this.label, this.value,
      {this.bold = false, this.fontSize = 14, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: fontSize,
                fontWeight:
                    bold ? FontWeight.w700 : FontWeight.w400,
                color: bold
                    ? AppColors.textPrimary
                    : AppColors.textSecondary)),
        Text(value,
            style: TextStyle(
                fontSize: fontSize,
                fontWeight:
                    bold ? FontWeight.w800 : FontWeight.w600,
                color: valueColor ??
                    (bold
                        ? AppColors.primary
                        : AppColors.textPrimary))),
      ],
    );
  }
}
