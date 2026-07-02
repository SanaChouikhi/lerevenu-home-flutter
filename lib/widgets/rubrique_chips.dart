import 'package:flutter/material.dart';
import '../core/category_style.dart';
import '../core/theme.dart';
import '../data/models/category.dart';

/// Horizontal list of rubrique chips (Bourse, Immobilier, Placements...).
/// Controlled component: the parent owns `selectedLabel` and reacts to
/// `onSelected`, so the visual selection and the filtered article list
/// below always stay in sync (single source of truth in HomeScreen).
class RubriqueChips extends StatelessWidget {
  final List<RubriqueCategory> rubriques;
  final String? selectedLabel;
  final ValueChanged<String>? onSelected;

  const RubriqueChips({
    super.key,
    required this.rubriques,
    this.selectedLabel,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: rubriques.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, i) {
          final r = rubriques[i];
          final isSelected = selectedLabel == r.label;
          final style = CategoryStyle.of(r.label);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelected?.call(r.label),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.ink : AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.ink : AppColors.divider,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(r.icon,
                      size: 16,
                      color: isSelected ? Colors.white : style.color),
                  const SizedBox(width: 6),
                  Text(
                    r.label,
                    style: AppTypography.body(
                      size: 13,
                      weight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
