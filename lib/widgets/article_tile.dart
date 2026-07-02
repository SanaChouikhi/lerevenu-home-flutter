import 'package:flutter/material.dart';
import '../core/category_style.dart';
import '../core/formatters.dart';
import '../core/theme.dart';
import '../data/models/article.dart';
import 'article_thumbnail.dart';
import 'premium_badge.dart';

/// Compact horizontal row used in the main article feed.
/// Kept intentionally simple/flat (no shadow) so it reads as secondary
/// to the HeroArticleCard, reinforcing the page's information hierarchy.
class ArticleTile extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const ArticleTile({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(article.category);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ArticleThumbnail(category: article.category, width: 88, height: 72),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        article.category.toUpperCase(),
                        style: AppTypography.mono(
                            size: 10, weight: FontWeight.w700, color: style.color),
                      ),
                      if (article.isPremium) ...[
                        const SizedBox(width: 6),
                        const PremiumBadge(fontSize: 9),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    article.title,
                    style: AppTypography.body(
                        size: 14, weight: FontWeight.w600, color: AppColors.ink),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${article.author}  •  ${formatArticleDate(article.publishedAt)}',
                    style: AppTypography.body(size: 10, color: AppColors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
