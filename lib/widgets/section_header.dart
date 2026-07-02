import 'package:flutter/material.dart';
import '../core/theme.dart';

/// Reused for every section title on the page ("À la une", "Bourse"...).
/// Optional trailing action keeps a single component for both static and
/// "Voir tout"-style headers instead of two near-duplicate widgets.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.lg, AppSpacing.md, AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTypography.display(size: 19)),
          if (actionLabel != null)
            GestureDetector(
              onTap: onActionTap,
              child: Text(
                actionLabel!,
                style: AppTypography.body(
                    size: 13, weight: FontWeight.w600, color: AppColors.bronze),
              ),
            ),
        ],
      ),
    );
  }
}
