import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/models/category.dart';

/// Horizontal scrolling strip of market indices.
///
/// This is the page's signature element: it's the one thing a reader of
/// a financial media expects to see at a glance, and it visually anchors
/// the app in Le Revenu's editorial world (Bourse, marchés) from the very
/// first pixels — rather than a generic hero banner.
class MarketTicker extends StatelessWidget {
  final List<MarketIndex> indices;

  const MarketTicker({super.key, required this.indices});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: AppColors.ink,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: indices.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.lg),
        itemBuilder: (context, i) => _TickerItem(index: indices[i]),
      ),
    );
  }
}

class _TickerItem extends StatelessWidget {
  final MarketIndex index;
  const _TickerItem({required this.index});

  @override
  Widget build(BuildContext context) {
    final positive = index.isPositive;
    final color = positive ? const Color(0xFF6FCF97) : const Color(0xFFEB5757);
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(index.label, style: AppTypography.mono(size: 11, color: Colors.white70)),
          const SizedBox(width: AppSpacing.sm),
          Text(
            index.value.toStringAsFixed(2),
            style: AppTypography.mono(size: 11, weight: FontWeight.w600, color: Colors.white),
          ),
          const SizedBox(width: AppSpacing.xs),
          Icon(
            positive ? Icons.arrow_drop_up_rounded : Icons.arrow_drop_down_rounded,
            color: color,
            size: 16,
          ),
          Text(
            '${positive ? '+' : ''}${index.changePercent.toStringAsFixed(2)}%',
            style: AppTypography.mono(size: 11, weight: FontWeight.w600, color: color),
          ),
        ],
      ),
    );
  }
}
