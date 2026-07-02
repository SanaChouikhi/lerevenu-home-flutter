# Le Revenu — Home Page mobile (test technique Overlord Technologies)

## Vision

Le Revenu est une presse financière historique (print, depuis 1967) récemment reprise
pour être modernisée numériquement. En étudiant lerevenu.com, j'ai identifié des
éléments distinctifs de son identité éditoriale que j'ai volontairement repris pour
que l'app ne soit pas une simple "home page fintech générique" :

- **Contenu Premium** (`Décision Bourse`) : le vrai site distingue clairement ses
  analyses réservées aux abonnés (badge "Premium") du reste du flux éditorial.
- **Vidéos courtes** : une section dédiée à des formats courts, humains, économiques
  ("Combien gagne vraiment...", portraits d'entrepreneurs...).
- **Bannières de service** : des blocs promotionnels type "Pourquoi faire un bilan
  patrimonial ?" qui mêlent conseil éditorial et service (bilan, simulateur).

**Élément signature** : la bande de tickers de marché en haut de page. C'est la
première chose qu'un lecteur d'un média financier s'attend à voir — elle ancre
immédiatement l'app dans l'univers du Revenu, plutôt qu'un hero générique.

## Design tokens

Après une capture d'écran du vrai lerevenu.com, j'ai ajusté la palette pour coller
fidèlement à l'identité de marque plutôt que de garder une interprétation libre :

- **Couleurs** : fond rose-crème `#F7ECE3`, quasi-noir `#1A1613` (bandeau, nav, états
  sélectionnés), rouge bordeaux `#8C1E27` (titres, logo), or `#D9A125` (badge Premium
  — identique au vrai site).
- **Typographie** : *Playfair Display* pour les titres éditoriaux (identité presse),
  *Inter* pour le corps de texte, *IBM Plex Mono* pour les données chiffrées.

**Choix assumé sur les images** : je n'ai pas reproduit les vraies photos du site
(question de droits + inutile pour évaluer le code). À la place, chaque vignette
affiche un mini-graphique généré (type sparkline) coloré par rubrique — un clin
d'œil à l'identité "marchés financiers" du Revenu sans copier de contenu existant.

## Architecture

```
lib/
  core/            → design tokens (theme.dart) + mapping catégorie→couleur/icône
  data/
    models/        → Article, RubriqueCategory, MarketIndex, ShortVideo (POJO purs)
    fake_data.dart → source de données fictives centralisée
  widgets/         → composants réutilisables (aucun ne connaît fake_data.dart)
  screens/
    home_screen.dart → assemble les widgets, seule couche qui lit les données
  main.dart
```

**Pourquoi cette séparation ?**
Les widgets (`HeroArticleCard`, `ArticleTile`, `MarketTicker`...) ne dépendent que des
modèles (`Article`, `MarketIndex`), jamais de `FakeData` directement. Le jour où une
vraie API arrive, seul `home_screen.dart` change (remplacer `FakeData.articles` par
un appel repository) — aucun widget n'a besoin d'être touché.

`CategoryStyle` centralise le mapping catégorie → couleur/icône utilisé par 4 widgets
différents, pour éviter de dupliquer des `switch` un peu partout.

## Choix techniques notables

- **Pas d'images réseau** : les vignettes d'articles (`ArticleThumbnail`) sont des
  dégradés colorés par catégorie plutôt que des images chargées depuis Internet.
  Pour un test avec fake data, charger de vraies images ajoute de la latence et des
  états d'erreur qui ne reflètent pas la performance réelle de l'UI. Le modèle
  `Article` garde un champ `imageUrl` pour une intégration API future.
- **`google_fonts`** est le seul package externe utilisé (autorisé par l'énoncé) : il
  télécharge les polices au premier lancement puis les met en cache. Une connexion
  est donc nécessaire au tout premier run.
- **État local minimal** : le filtre de rubrique et l'onglet actif de la nav sont
  gérés dans `HomeScreen` (`_selectedRubrique`, `_navIndex`) — `RubriqueChips` est un
  composant **contrôlé** (stateless, piloté par le parent) pour garantir que le
  surlignage de la puce et la liste filtrée restent toujours synchronisés. Pas de
  state management externe (Provider/Bloc) volontairement, la page ne le justifie
  pas encore.
- **Spacing scale** (`AppSpacing.xs/sm/md/lg/xl`) au lieu de valeurs magiques, pour
  garder une cohérence visuelle et faciliter les futurs ajustements.

## Pour lancer le projet

​```bash
flutter create .   # régénère les dossiers de plateforme (non versionnés)
flutter pub get
flutter run -d chrome   # ou flutter run pour mobile/desktop
​```

## Ce que je ferais ensuite avec plus de temps

- Extraire un `ArticleRepository` (interface) pour préparer le branchement API.
- Ajouter un état de chargement / pull-to-refresh sur la liste.
- Tests widgets sur `HeroArticleCard` et `ArticleTile`.
- Dark mode (les tokens de couleur s'y prêtent déjà).
