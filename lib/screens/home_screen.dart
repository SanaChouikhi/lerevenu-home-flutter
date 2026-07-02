import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/fake_data.dart';
import '../widgets/article_tile.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/cta_banner.dart';
import '../widgets/hero_article_card.dart';
import '../widgets/market_ticker.dart';
import '../widgets/rubrique_chips.dart';
import '../widgets/section_header.dart';
import '../widgets/short_video_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  // Single source of truth for the rubrique filter — drives both the
  // chip highlight (RubriqueChips) and the filtered article feed below.
  String? _selectedRubrique;

  void _onRubriqueSelected(String label) {
    setState(() {
      // Tapping the already-selected chip clears the filter (toggle).
      _selectedRubrique = _selectedRubrique == label ? null : label;
    });
  }

  @override
  Widget build(BuildContext context) {
    final featured = FakeData.featured;
    final feed = _selectedRubrique == null
        ? FakeData.feed
        : FakeData.articles
            .where((a) => !a.isFeatured && a.category == _selectedRubrique)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.brand,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('R',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16)),
            ),
            const SizedBox(width: 8),
            Text('LE REVENU', style: AppTypography.display(size: 19)),
          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: AppColors.ink),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.ink),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          children: [
            MarketTicker(indices: FakeData.marketIndices),
            const SizedBox(height: AppSpacing.md),
            HeroArticleCard(article: featured, onTap: () {}),
            const SectionHeader(title: 'Rubriques'),
            RubriqueChips(
              rubriques: FakeData.rubriques,
              selectedLabel: _selectedRubrique,
              onSelected: _onRubriqueSelected,
            ),

            // "Décision Bourse" — contenu premium, distinct du flux éditorial
            // classique (repris de la rubrique du même nom sur lerevenu.com).
            const SectionHeader(title: 'Décision Bourse', actionLabel: 'Voir tout'),
            ...FakeData.decisionBourse.map(
              (a) => ArticleTile(article: a, onTap: () {}),
            ),

            // Carrousel de vidéos courtes — format distinctif du vrai site.
            const SectionHeader(title: 'L\'actualité en vidéos courtes'),
            SizedBox(
              height: 168,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: FakeData.shortVideos
                    .map((v) => ShortVideoCard(video: v, onTap: () {}))
                    .toList(),
              ),
            ),

            SectionHeader(
              title: _selectedRubrique == null ? 'À la une' : _selectedRubrique!,
            ),
            if (feed.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md, vertical: AppSpacing.lg),
                child: Text(
                  'Aucun article dans cette rubrique pour le moment.',
                  style: AppTypography.body(size: 13),
                ),
              )
            else
              ...feed.map(
                (a) => ArticleTile(article: a, onTap: () {}),
              ),

            // Bannière de service — reprend le ton des blocs promo du site
            // réel ("Pourquoi faire un bilan patrimonial ?").
            CtaBanner(
              title: 'Pourquoi faire un bilan patrimonial ?',
              description:
                  'Un expert indépendant du Revenu analyse votre situation pour identifier les failles et sécuriser votre patrimoine.',
              actionLabel: 'En savoir plus',
              icon: Icons.account_balance_rounded,
              onTap: () {},
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }
}
