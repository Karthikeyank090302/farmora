// lib/core/utils/app_router.dart
import 'package:flutter/material.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/product/screens/product_listing_screen.dart';
import '../../features/product/screens/product_detail_screen.dart';
import '../../features/cart/screens/cart_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/chatbot/screens/chatbot_screen.dart';
import '../shell/app_shell.dart';

class AppRouter {
  static const String shell     = '/';
  static const String login     = '/login';
  static const String products  = '/products';
  static const String productDetail = '/product-detail';
  static const String cart      = '/cart';
  static const String profile   = '/profile';
  static const String chatbot   = '/chatbot';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return _fadeRoute(const LoginScreen(), settings);

      case '/':
        return _fadeRoute(const AppShell(), settings);

      case products:
        final args = settings.arguments as Map<String, dynamic>?;
        return _slideRoute(
          ProductListingScreen(category: args?['category'] ?? 'All'),
          settings,
        );

      case productDetail:
        final args = settings.arguments as Map<String, dynamic>;
        return _slideRoute(
          ProductDetailScreen(productId: args['id'] as String),
          settings,
        );

      case chatbot:
        return _slideUpRoute(const ChatbotScreen(), settings);

      default:
        return _fadeRoute(const AppShell(), settings);
    }
  }

  // ── Transitions ────────────────────────────────────────────────────────────

  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 200),
    );
  }

  static PageRouteBuilder _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final tween = Tween(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
            position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 280),
    );
  }

  static PageRouteBuilder _slideUpRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final tween = Tween(
          begin: const Offset(0.0, 1.0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
            position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
