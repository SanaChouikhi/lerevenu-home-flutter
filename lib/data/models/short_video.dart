/// A short-form video, mirroring Le Revenu's "actualité en vidéos courtes"
/// format on the real site (portrait, personality/economy-driven stories).
class ShortVideo {
  final String id;
  final String title;
  final String category;

  const ShortVideo({
    required this.id,
    required this.title,
    required this.category,
  });
}
