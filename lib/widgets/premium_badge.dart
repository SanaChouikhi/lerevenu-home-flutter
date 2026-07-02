import 'package:flutter/material.dart';
import '../core/theme.dart';

/// Small "Premium" tag reused on both HeroArticleCard and ArticleTile,
/// mirroring the real lerevenu.com pattern of marking analysis content
/// (e.g. "Décision Bourse") as subscriber-only.
class PremiumBadge extends StatelessWidget {
  final double fontSize;

  const PremiumBadge({super.key, this.fontSize = 10});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_rounded, size: fontSize + 2, color: AppColors.ink),
          const SizedBox(width: 3),
          Text(
            'PREMIUM',
            style: AppTypography.mono(
              size: fontSize,
              weight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
