import 'package:flutter/material.dart';
import 'theme.dart';

/// Maps a rubrique name to a consistent color + icon across the whole app.
/// Centralizing this avoids duplicating switch-statements in every widget
/// that needs to render a category (hero, list tile, chip...).
class CategoryStyle {
  final Color color;
  final IconData icon;

  const CategoryStyle(this.color, this.icon);

  static const Map<String, CategoryStyle> _map = {
    'Bourse': CategoryStyle(AppColors.gold, Icons.show_chart_rounded),
    'Immobilier': CategoryStyle(Color(0xFF3B6E8F), Icons.apartment_rounded),
    'Placements': CategoryStyle(AppColors.positive, Icons.savings_rounded),
    'Fiscalité': CategoryStyle(AppColors.bronze, Icons.receipt_long_rounded),
    'Assurance': CategoryStyle(Color(0xFF6B4E8E), Icons.shield_rounded),
    'Retraite': CategoryStyle(Color(0xFFB3402A), Icons.beach_access_rounded),
  };

  static CategoryStyle of(String category) =>
      _map[category] ?? const CategoryStyle(AppColors.ink, Icons.article_rounded);
}
