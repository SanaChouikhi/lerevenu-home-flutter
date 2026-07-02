import 'package:flutter/material.dart';
import '../core/category_style.dart';
import '../core/formatters.dart';
import '../core/theme.dart';
import '../data/models/article.dart';
import 'article_thumbnail.dart';
import 'premium_badge.dart';

/// Large featured card for the "actualité principale". Visually distinct
/// from a regular ArticleTile (bigger illustration, serif headline) since
/// it carries the strongest editorial hierarchy on the page.
class HeroArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const HeroArticleCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(article.category);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ArticleThumbnail(
              category: article.category,
              width: double.infinity,
              height: 160,
              borderRadius: BorderRadius.zero,
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: style.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          article.category.toUpperCase(),
                          style: AppTypography.mono(
                              size: 10,
                              weight: FontWeight.w700,
                              color: style.color),
                        ),
                      ),
                      if (article.isPremium) ...[
                        const SizedBox(width: 6),
                        const PremiumBadge(),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(article.title, style: AppTypography.display(size: 20)),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    article.excerpt,
                    style: AppTypography.body(size: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${article.author}  •  ${formatArticleDate(article.publishedAt)}',
                    style: AppTypography.body(size: 11, color: AppColors.inkSoft),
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
