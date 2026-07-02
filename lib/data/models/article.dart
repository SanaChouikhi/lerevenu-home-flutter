/// Represents a single editorial article.
/// Kept minimal and UI-agnostic on purpose so it can later be mapped
/// 1:1 from a real API response without touching the widgets.
class Article {
  final String id;
  final String category;
  final String title;
  final String excerpt;
  final String imageUrl;
  final String readTime;
  final DateTime publishedAt;
  final bool isFeatured;
  final bool isPremium;
  final String author;

  const Article({
    required this.id,
    required this.category,
    required this.title,
    required this.excerpt,
    required this.imageUrl,
    required this.readTime,
    required this.publishedAt,
    this.isFeatured = false,
    this.isPremium = false,
    this.author = 'Le Revenu',
  });
}
