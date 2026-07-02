import 'package:flutter/material.dart';
import '../core/theme.dart';

/// Reusable promotional banner, mirroring the real site's inline service
/// blocks ("Pourquoi faire un bilan patrimonial ?", "Simulez votre capacité
/// d'emprunt"). One widget, parameterized, instead of duplicating markup
/// for every promo block on the page.
class CtaBanner extends StatelessWidget {
  final String title;
  final String description;
  final String actionLabel;
  final IconData icon;
  final VoidCallback? onTap;

  const CtaBanner({
    super.key,
    required this.title,
    required this.description,
    required this.actionLabel,
    this.icon = Icons.insights_rounded,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.gold, size: 26),
          const SizedBox(height: AppSpacing.sm),
          Text(title,
              style: AppTypography.display(size: 17, color: Colors.white)),
          const SizedBox(height: 6),
          Text(
            description,
            style: AppTypography.body(size: 12, color: Colors.white70),
          ),
          const SizedBox(height: AppSpacing.md),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                actionLabel,
                style: AppTypography.body(
                  size: 13,
                  weight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
