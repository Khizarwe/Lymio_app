import 'package:flutter/material.dart';

/// Centralized color palette for the app.
/// No hardcoded colors should be used outside this file.
abstract final class AppColors {
  AppColors._();

  // Primary — Deep Indigo
  static const Color primary = Color(0xFF1E1E2E); // Deeper, more modern
  static const Color primaryLight = Color(0xFF32324D);
  static const Color primaryDark = Color(0xFF0F0F1A);

  // Secondary
  static const Color secondary = Color(0xFF6C5CE7); // Vibrant purple

  // Accent — Electric Cyan / Futuristic
  static const Color accent = Color(0xFF00FFD1);
  static const Color accentLight = Color(0xFF70FFEB);
  static const Color accentDark = Color(0xFF00BFA5);

  // Background — Dark AI style
  static const Color background = Color(0xFF0B0B14);
  static const Color backgroundDarker = Color(0xFF06060A);
  static const Color backgroundElevated = Color(0xFF141421);

  // Surface (cards, dialogs)
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceVariant = Color(0xFF25253D);

  // Semantic
  static const Color error = Color(0xFFFF4B4B);
  static const Color success = Color(0xFF00F291);
  static const Color warning = Color(0xFFFFD166);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0AB);
  static const Color textTertiary = Color(0xFF6F6F79);

  // Divider & borders
  static const Color divider = Color(0xFF232333);
  static const Color border = Color(0xFF2D2D3F);

  // Gradients
  static const List<Color> mainGradient = [
    Color(0xFF0B0B14),
    Color(0xFF1E1E2E),
  ];
}
