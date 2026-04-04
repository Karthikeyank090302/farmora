import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  static const List<Map<String, dynamic>> orders = [
    {
      "id": "ORD123",
      "date": "05 Apr 2026",
      "total": 150,
      "status": "Delivered",
      "items": ["Tomato × 2kg", "Carrot × 1kg"],
    },
    {
      "id": "ORD124",
      "date": "06 Apr 2026",
      "total": 200,
      "status": "In Transit",
      "items": ["Spinach × 2 bunches", "Onion × 3kg"],
    },
    {
      "id": "ORD125",
      "date": "07 Apr 2026",
      "total": 95,
      "status": "Pending",
      "items": ["Potato × 4kg"],
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Delivered":
        return AppColors.success;
      case "In Transit":
        return AppColors.info;
      case "Pending":
        return AppColors.warning;
      case "Cancelled":
        return AppColors.error;
      default:
        return AppColors.grey400;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case "Delivered":
        return Icons.check_circle_rounded;
      case "In Transit":
        return Icons.local_shipping_outlined;
      case "Pending":
        return Icons.schedule_rounded;
      case "Cancelled":
        return Icons.cancel_outlined;
      default:
        return Icons.help_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Orders',
            style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: orders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long_outlined,
                      size: 72, color: AppColors.grey400),
                  const SizedBox(height: 16),
                  const Text('No orders yet',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary)),
                  const SizedBox(height: 8),
                  const Text('Your orders will appear here',
                      style: TextStyle(
                          fontSize: 14, color: AppColors.textSecondary)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final statusColor = _statusColor(order["status"]);
                final statusIcon = _statusIcon(order["status"]);

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 3)),
                    ],
                  ),
                  child: Column(
                    children: [
                      // ─── Order Header ──────────────────────────
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18)),
                        ),
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.receipt_outlined,
                                    size: 16,
                                    color: AppColors.textSecondary),
                                const SizedBox(width: 6),
                                Text(
                                  order["id"],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: AppColors.textPrimary),
                                ),
                              ],
                            ),
                            // Status badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: statusColor.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(statusIcon,
                                      size: 12, color: statusColor),
                                  const SizedBox(width: 4),
                                  Text(
                                    order["status"],
                                    style: TextStyle(
                                        color: statusColor,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ─── Order Body ────────────────────────────
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Items
                            ...((order["items"] as List<String>)
                                .map((item) => Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 4),
                                      child: Row(
                                        children: [
                                          const Icon(
                                              Icons.circle,
                                              size: 5,
                                              color: AppColors.primaryLight),
                                          const SizedBox(width: 8),
                                          Text(
                                            item,
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: AppColors
                                                    .textSecondary),
                                          ),
                                        ],
                                      ),
                                    ))),
                            const SizedBox(height: 12),
                            const Divider(
                                color: AppColors.divider, height: 1),
                            const SizedBox(height: 12),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                        Icons.calendar_today_outlined,
                                        size: 13,
                                        color: AppColors.textSecondary),
                                    const SizedBox(width: 4),
                                    Text(
                                      order["date"],
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                                Text(
                                  '₹${order["total"]}',
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Actions
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {},
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                          color: AppColors.primaryLight),
                                      foregroundColor:
                                          AppColors.primaryLight,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                    ),
                                    child: const Text('View Details',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                                if (order["status"] == "Delivered") ...[
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                      ),
                                      child: const Text('Reorder',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white)),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
