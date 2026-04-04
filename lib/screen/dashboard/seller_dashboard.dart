import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../widgets/dashboard/metric_card.dart';
import '../../widgets/dashboard/top_products_card.dart';
import '../../widgets/dashboard/recent_orders_card.dart';
import '../../widgets/dashboard/weekly_chart_card.dart';
import '../../widgets/dashboard/inventory_card.dart';

class SellerDashboard extends StatefulWidget {
  const SellerDashboard({super.key});

  @override
  State<SellerDashboard> createState() => _SellerDashboardState();
}

class _SellerDashboardState extends State<SellerDashboard> {
  int _selectedNav = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.grid_view_rounded, label: 'Dashboard'),
    _NavItem(icon: Icons.receipt_long_outlined, label: 'Orders'),
    _NavItem(icon: Icons.inventory_2_outlined, label: 'Products'),
    _NavItem(icon: Icons.add_box_outlined, label: 'Add Listing'),
    _NavItem(icon: Icons.bar_chart_rounded, label: 'Sales Report'),
    _NavItem(icon: Icons.account_balance_wallet_outlined, label: 'Payouts'),
    _NavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    if (isWide) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Row(
          children: [
            _Sidebar(
              navItems: _navItems,
              selected: _selectedNav,
              onSelect: (i) => setState(() => _selectedNav = i),
            ),
            Expanded(child: _DashboardBody()),
          ],
        ),
      );
    }

    // Mobile: bottom nav + drawer
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.eco_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            const Text('Farm Fresh',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17)),
          ],
        ),
        actions: [
          Builder(
            builder: (ctx) => IconButton(
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: _Sidebar(
          navItems: _navItems,
          selected: _selectedNav,
          onSelect: (i) {
            setState(() => _selectedNav = i);
            Navigator.pop(context);
          },
        ),
      ),
      body: _DashboardBody(),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

// ─── Sidebar ──────────────────────────────────────────────────────────────────

class _Sidebar extends StatelessWidget {
  final List<_NavItem> navItems;
  final int selected;
  final ValueChanged<int> onSelect;

  const _Sidebar(
      {required this.navItems,
      required this.selected,
      required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: AppColors.surface,
      child: Column(
        children: [
          // Profile header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            decoration: const BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: AppColors.divider, width: 0.5)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primarySurface,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: AppColors.primaryLight.withOpacity(0.3),
                        width: 1.5),
                  ),
                  child: const Center(
                    child: Text('RK',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryLight)),
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Rajan's Farm",
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary),
                          overflow: TextOverflow.ellipsis),
                      Text('Madurai, TN',
                          style: TextStyle(
                              fontSize: 11, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _sectionLabel('Store'),
                ...List.generate(4, (i) => _NavTile(
                      item: navItems[i],
                      active: selected == i,
                      onTap: () => onSelect(i),
                    )),
                _sectionLabel('Analytics'),
                ...List.generate(2, (i) => _NavTile(
                      item: navItems[i + 4],
                      active: selected == (i + 4),
                      onTap: () => onSelect(i + 4),
                    )),
                _sectionLabel('Account'),
                _NavTile(
                  item: navItems[6],
                  active: selected == 6,
                  onTap: () => onSelect(6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(label.toUpperCase(),
            style: const TextStyle(
                fontSize: 10,
                letterSpacing: 0.8,
                color: AppColors.textHint,
                fontWeight: FontWeight.w500)),
      );
}

class _NavTile extends StatelessWidget {
  final _NavItem item;
  final bool active;
  final VoidCallback onTap;

  const _NavTile(
      {required this.item, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: active ? AppColors.primarySurface : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: active
              ? Border.all(
                  color: AppColors.primaryLight.withOpacity(0.25), width: 0.5)
              : null,
        ),
        child: Row(
          children: [
            Icon(item.icon,
                size: 17,
                color:
                    active ? AppColors.primaryLight : AppColors.textSecondary),
            const SizedBox(width: 10),
            Text(item.label,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                    color: active
                        ? AppColors.primaryLight
                        : AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

// ─── Dashboard Body ───────────────────────────────────────────────────────────

class _DashboardBody extends StatelessWidget {
  const _DashboardBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning, Rajan 🌾',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary)),
                  SizedBox(height: 3),
                  Text('Saturday, 4 April 2026',
                      style: TextStyle(
                          fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _AlertBadge(
                      label: '3 low stock alerts',
                      bgColor: const Color(0xFFFFF3E0),
                      textColor: AppColors.warning),
                  const SizedBox(height: 6),
                  _AlertBadge(
                      label: 'Harvest season active',
                      bgColor: AppColors.primarySurface,
                      textColor: AppColors.primaryLight),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Metrics row
          LayoutBuilder(builder: (context, constraints) {
            final cols = constraints.maxWidth > 500 ? 4 : 2;
            return GridView.count(
              crossAxisCount: cols,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: constraints.maxWidth > 500 ? 1.5 : 1.4,
              children: const [
                MetricCard(
                  label: 'Revenue this month',
                  value: '₹48,250',
                  delta: '+12% vs last month',
                  deltaUp: true,
                ),
                MetricCard(
                  label: 'Orders received',
                  value: '186',
                  delta: '+8 today',
                  deltaUp: true,
                ),
                MetricCard(
                  label: 'Products listed',
                  value: '24',
                  delta: '4 pending review',
                  deltaUp: null,
                ),
                MetricCard(
                  label: 'Avg. order value',
                  value: '₹259',
                  delta: '-3% vs last month',
                  deltaUp: false,
                ),
              ],
            );
          }),

          const SizedBox(height: 16),

          // Mid row
          LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 560) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(child: TopProductsCard()),
                  SizedBox(width: 14),
                  Expanded(child: RecentOrdersCard()),
                ],
              );
            }
            return const Column(
              children: [
                TopProductsCard(),
                SizedBox(height: 14),
                RecentOrdersCard(),
              ],
            );
          }),

          const SizedBox(height: 16),

          // Bottom row
          LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 560) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(flex: 2, child: WeeklyChartCard()),
                  SizedBox(width: 14),
                  Expanded(child: InventoryCard()),
                ],
              );
            }
            return const Column(
              children: [
                WeeklyChartCard(),
                SizedBox(height: 14),
                InventoryCard(),
              ],
            );
          }),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _AlertBadge extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _AlertBadge(
      {required this.label,
      required this.bgColor,
      required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600, color: textColor)),
    );
  }
}
