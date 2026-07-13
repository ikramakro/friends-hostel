import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

/// Central design tokens: brand palette, semantic status colors and spacing.
/// Every screen should reference these instead of hard-coding hex values.
class AppColors {
  AppColors._();

  // Brand — a professional teal/green used for the accent and primary actions.
  static const Color brand = Color(0xFF0F766E);
  static const Color brandDark = Color(0xFF115E59);
  static const Color brandLight = Color(0xFF14B8A6);

  // Semantic status colors (badges, KPI warnings, payment states).
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color danger = Color(0xFFDC2626);
  static const Color info = Color(0xFF2563EB);
  static const Color neutral = Color(0xFF64748B);

  // Light surfaces.
  static const Color lightScaffold = Color(0xFFF1F5F9);
  static const Color lightCard = Color(0xFFFFFFFF);

  // Dark surfaces.
  static const Color darkScaffold = Color(0xFF0B1120);
  static const Color darkCard = Color(0xFF111827);

  /// Fluent accent swatch derived from the brand color.
  static final fluent.AccentColor accent = fluent.AccentColor.swatch(const {
    'darkest': Color(0xFF042F2E),
    'darker': Color(0xFF064E3B),
    'dark': Color(0xFF0B5B54),
    'normal': brand,
    'light': Color(0xFF14B8A6),
    'lighter': Color(0xFF5EEAD4),
    'lightest': Color(0xFF99F6E4),
  });
}

/// Consistent spacing scale (4/8/12/16/24/32).
class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double radius = 10;
}
