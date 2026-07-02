import 'package:flutter/material.dart';
import '../core/category_style.dart';
import '../core/theme.dart';
import '../data/models/short_video.dart';

/// Portrait card for "L'actualité en vidéos courtes" — a distinctive
/// format on the real lerevenu.com home page (human-interest / economy
/// mini-stories), different in shape from the flat ArticleTile on purpose.
class ShortVideoCard extends StatelessWidget {
  final ShortVideo video;
  final VoidCallback? onTap;

  const ShortVideoCard({super.key, required this.video, this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(video.category);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 112,
        height: 168,
        margin: const EdgeInsets.only(right: AppSpacing.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [style.color.withOpacity(0.9), AppColors.ink],
          ),
        ),
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 16),
            ),
            Text(
              video.title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body(
                size: 12,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
