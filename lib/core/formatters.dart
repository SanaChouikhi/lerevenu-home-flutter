/// Formats a date like lerevenu.com's byline: "01.07.2026 à 10h48".
/// Written by hand (no `intl` dependency) since it's a single fixed format.
String formatArticleDate(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(date.day)}.${two(date.month)}.${date.year} à ${two(date.hour)}h${two(date.minute)}';
}
