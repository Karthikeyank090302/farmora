import 'package:flutter/material.dart';

class AppColors {
  // 🌿 Primary Palette — earthy & vibrant
  static const Color primary = Color(0xFF1B5E20);       // Deep forest green
  static const Color primaryLight = Color(0xFF2E7D32);  // Mid green
  static const Color primarySurface = Color(0xFFE8F5E9); // Soft mint surface

  static const Color secondary = Color(0xFFF9A825);     // Warm amber / harvest gold
  static const Color secondaryLight = Color(0xFFFFF8E1); // Pale amber tint

  static const Color background = Color(0xFFF6FAF4);    // Near-white with green tint
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F4EF);

  // Status
  static const Color success = Color(0xFF388E3C);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF0288D1);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF5C6560);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Neutral
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color divider = Color(0xFFE0E0E0);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroBanner = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
