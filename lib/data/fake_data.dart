import 'package:flutter/material.dart';
import 'models/article.dart';
import 'models/category.dart';
import 'models/short_video.dart';

/// Centralized fake data source.
///
/// In a real app this file is replaced by a repository backed by an API
/// (e.g. ArticleRepository.fetchHome()) — screens and widgets never talk
/// to this file directly for that reason (see README).
class FakeData {
  FakeData._();

  static const List<RubriqueCategory> rubriques = [
    RubriqueCategory(label: 'Bourse', icon: Icons.show_chart_rounded),
    RubriqueCategory(label: 'Immobilier', icon: Icons.apartment_rounded),
    RubriqueCategory(label: 'Placements', icon: Icons.savings_rounded),
    RubriqueCategory(label: 'Fiscalité', icon: Icons.receipt_long_rounded),
    RubriqueCategory(label: 'Assurance', icon: Icons.shield_rounded),
    RubriqueCategory(label: 'Retraite', icon: Icons.beach_access_rounded),
  ];

  static const List<MarketIndex> marketIndices = [
    MarketIndex(label: 'CAC 40', value: 8123.45, changePercent: 0.82),
    MarketIndex(label: 'Bitcoin', value: 61200, changePercent: -1.24),
    MarketIndex(label: 'EUR/USD', value: 1.087, changePercent: 0.11),
    MarketIndex(label: 'Or (once)', value: 2385.60, changePercent: 0.34),
    MarketIndex(label: 'S&P 500', value: 5432.10, changePercent: -0.42),
  ];

  static final List<Article> articles = [
    Article(
      id: '1',
      category: 'Placements',
      title: 'Assurance-vie : les fonds euros retrouvent des couleurs en 2026',
      excerpt:
          'Après trois années de rendements en berne, plusieurs assureurs annoncent des taux revalorisés dès le premier trimestre.',
      imageUrl: '',
      readTime: '4 min',
      publishedAt: DateTime(2026, 7, 2, 8, 30),
      isFeatured: true,
    ),
    Article(
      id: '2',
      category: 'Bourse',
      title: 'Ces valeurs technologiques que les gérants surveillent cet été',
      excerpt:
          'Entre résultats trimestriels et taux d\'intérêt, le marché entre dans une phase décisive.',
      imageUrl: '',
      readTime: '3 min',
      publishedAt: DateTime(2026, 7, 2, 7, 15),
      isPremium: true,
      author: 'Camille Vasseur',
    ),
    Article(
      id: '3',
      category: 'Immobilier',
      title: 'Crédit immobilier : les taux repassent sous la barre des 3 %',
      excerpt:
          'Une embellie qui pourrait relancer les transactions dans les grandes métropoles françaises.',
      imageUrl: '',
      readTime: '5 min',
      publishedAt: DateTime(2026, 7, 1, 18, 0),
    ),
    Article(
      id: '4',
      category: 'Fiscalité',
      title: 'Impôts 2026 : trois niches fiscales encore méconnues',
      excerpt:
          'Un tour d\'horizon des dispositifs les plus avantageux pour réduire sa note fiscale.',
      imageUrl: '',
      readTime: '6 min',
      publishedAt: DateTime(2026, 7, 1, 12, 45),
    ),
    Article(
      id: '5',
      category: 'Assurance',
      title: 'Comparateur assurance-emprunteur : ce qui change avec la loi Lemoine',
      excerpt:
          'Deux ans après son entrée en vigueur, le bilan est contrasté pour les emprunteurs.',
      imageUrl: '',
      readTime: '4 min',
      publishedAt: DateTime(2026, 6, 30, 9, 0),
    ),
    Article(
      id: '6',
      category: 'Retraite',
      title: 'PER : faut-il transférer son ancien contrat Madelin ?',
      excerpt:
          'Les indépendants ont tout intérêt à comparer les frais avant de basculer vers le nouveau plan.',
      imageUrl: '',
      readTime: '3 min',
      publishedAt: DateTime(2026, 6, 29, 16, 20),
    ),
    Article(
      id: '7',
      category: 'Bourse',
      title: 'Ce titre industriel bloque sous une résistance clé : signal de vente ?',
      excerpt:
          'Après une forte hausse annuelle, le titre marque une pause. Les résultats restent solides mais des risques pèsent sur la suite.',
      imageUrl: '',
      readTime: '4 min',
      publishedAt: DateTime(2026, 7, 2, 10, 5),
      isPremium: true,
      author: 'Camille Vasseur',
    ),
    Article(
      id: '8',
      category: 'Placements',
      title: 'Plan d\'épargne retraite : les frais qui grignotent votre rendement',
      excerpt:
          'Entre frais d\'entrée, de gestion et d\'arbitrage, l\'écart de performance entre contrats peut dépasser 1 point par an.',
      imageUrl: '',
      readTime: '4 min',
      publishedAt: DateTime(2026, 6, 28, 11, 30),
    ),
  ];

  /// "Décision Bourse" — contenu premium type analyse technique, à part du
  /// flux éditorial classique (repris de la rubrique du même nom sur le
  /// vrai site lerevenu.com).
  static List<Article> get decisionBourse =>
      articles.where((a) => a.isPremium).toList();

  static const List<ShortVideo> shortVideos = [
    ShortVideo(id: 'v1', title: 'Combien gagne vraiment un influenceur ?', category: 'Placements'),
    ShortVideo(id: 'v2', title: 'Il a parié tôt sur une licorne de la tech', category: 'Bourse'),
    ShortVideo(id: 'v3', title: 'Canicule : le coût économique explose', category: 'Fiscalité'),
    ShortVideo(id: 'v4', title: 'Un présentateur célèbre face au fisc', category: 'Fiscalité'),
    ShortVideo(id: 'v5', title: 'Le nouveau numéro est en kiosque', category: 'Placements'),
  ];

  static Article get featured => articles.firstWhere((a) => a.isFeatured);

  static List<Article> get feed =>
      articles.where((a) => !a.isFeatured && !a.isPremium).toList();
}
