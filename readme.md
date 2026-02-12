# Bloc 02 – Projet Steam

Analyse de données de jeux vidéo pour comprendre les facteurs qui influencent la popularité et les ventes, et améliorer les décisions de mise en avant sur la plateforme Steam.

Projet réalisé dans le cadre de la certification **RNCP Niveau 6 – Concepteur Développeur en Science des données (Jedha Bootcamp)**.

## 1. Contexte & enjeux

- **Problématique métier :** Le marché Steam est extrêmement concurrentiel, avec une offre massive de jeux, des stratégies de prix très variées et des niveaux de satisfaction utilisateurs hétérogènes. L'objectif est de comprendre les dynamiques de genres, de prix, d’audience et de plateformes pour optimiser son positionnement.
- **Décideurs cibles :** Équipes stratégie, marketing, produit et business development

## 2. Objectifs du projet

- Analyser la structure du marché Steam (volumes, croissance, acteurs dominants).
- Identifier les genres, niveaux de prix et segments d’audience les plus porteurs.
- Étudier la satisfaction utilisateur via les avis.
- Construire un dashboard décisionnel.

## 3. Compétences mobilisées

- Analyse exploratoire de données (EDA) avec PySpark
- Nettoyage, transformation et feature engineering
- Agrégations avancées et création de métriques business
- Visualisation de données et storytelling
- Conception de dashboards interactifs sur Databricks SQL

## 4. Données

- **Source :** Dataset Steam (métadonnées des jeux : prix, genres, plateformes, langues, avis, âge requis, etc.)
- **Périmètre :**
   - Plusieurs dizaines de milliers de jeux
   - Données cumulées sur plusieurs années
- **Variables clés :**
   - Prix initial, discount
   - Genres
   - Plateformes (Windows, Mac, Linux)
   - Avis positifs / négatifs
   - Langues disponibles
   - Age requis (required_age)
   - Éditeur / développeur

Éditeur / développeur
## 5. Méthodologie

1. Préparation des données
   - Aplatissement des structures imbriquées
   - Nettoyage des colonnes texte
   - Conversion et normalisation des prix
   - Création de variables dérivées : price_bin (bins adaptatifs), age_cat, positive_ratio, métriques agrégées par genre, éditeur, plateforme

2. Analyse exploratoire
   - Analyse macro du marché (croissance, volumes)
   - Distribution des prix et identification des prix psychologiques
   - Analyse par genres, éditeurs et plateformes
   - Étude de la satisfaction utilisateur (avis)

3. Restitution & visualisation
   - Création de tables analytiques dans un schéma dédié
   - Construction d’un dashboard Databricks multi-pages

## 6. Résultats & recommandations

**Résultats clés :**
- Le marché Steam est dominé par des jeux à bas prix, avec une très forte densité entre 0€ et 10€.
- Certains genres (Action, Indie, Adventure) combinent volume élevé et forte visibilité.
- Les jeux très bien notés bénéficient d’un effet de réseau amplifiant leur succès.
- La majorité des jeux ciblent un public tout public (0–6 ans) selon l’âge requis déclaré.
- L’anglais est incontournable, mais plusieurs langues européennes et asiatiques sont stratégiques.

**Limites & pistes d’amélioration** :
- Intégrer des données réelles de temps de jeu améliorerait l’analyse.
- Une analyse temporelle plus fine permettrait d’étudier les cycles de vie des jeux.

## 7. Liens vers ressources Databricks 

Lien notebook :
https://dbc-f9ba1da2-4638.cloud.databricks.com/editor/notebooks/1664419214651202?o=3125588598009024

Lien dashboard : https://dbc-f9ba1da2-4638.cloud.databricks.com/dashboardsv3/01f0d6b033c31d119c0792b91f2ed81c/publishedo=3125588598009024

## 8. Organisation du projet

```text
.
├─ data/
│  ├─ raw/       # données brutes
│  └─ outputs/   # exports csv
├─ notebooks/    # notebooks Jupyter (sauvergarde Databricks)
└─ présentation/ # slides, exports captures d'images
