# Santé au Maroc : où manque-t-il des médecins ?

**Projet de 1re année de master** — Fatima-Ezzahraa Charki · Données : ministère de la Santé (2022–2024)

![Page « Régions et années » du tableau de bord](captures/sante-regions.jpg)

## La question
Les médecins et les lits d'hôpital sont-ils bien répartis entre les 12 régions du Maroc ?

## Résultats clés (2024)
- **46 % des médecins** exercent dans 2 régions : Casablanca-Settat et Rabat-Salé-Kénitra (12 798 sur 27 935).
- **Drâa-Tafilalet** compte **2,6 lits par médecin** (moyenne nationale : 1,0 ; Casablanca et Rabat : 0,7) et a perdu **8 % de ses médecins** entre 2023 et 2024.
- **Béni Mellal-Khénifra** perd des médecins chaque année : 1 065 en 2022, 1 006 en 2024.

## Recommandations
1. Prioriser Drâa-Tafilalet et le Sud (Guelmim-Oued Noun, Laâyoune-Sakia El Hamra : 2 lits par médecin ou plus).
2. Surveiller Béni Mellal-Khénifra.
3. Fiabiliser les données d'abord.

## Méthode
| Étape | Outil | Ce que j'ai fait |
|---|---|---|
| 1 | SQL Server | Modèle en étoile : une table de faits (`Fact_HealthIndicators`), des dimensions (`Dim_Region`, `Dim_Metric`, `Dim_Temps`) et des vues pour les totaux et les évolutions |
| 2 | Power Query | Nettoyage et harmonisation des noms de régions (accents, tirets, espaces) — voir [`power-query/`](power-query) |
| 3 | DAX | Lits par médecin, année précédente, évolution en %, Top 5, sélecteur d'indicateur — voir [`dax/mesures.dax`](dax/mesures.dax) |
| 4 | Power BI | Rapport de 4 pages : vue d'ensemble, régions et années, géographie, tendances |

## Qualité des données
J'ai trouvé et corrigé 3 erreurs dans les sources (voir [`dax/colonnes-calculees.dax`](dax/colonnes-calculees.dax)) :
- des totaux comptés deux fois (régions + provinces) → colonne `Niveau` et filtre « Région » ;
- 2 valeurs fausses (Casablanca-Settat 2023, Dakhla 2023) → colonne `Donnee fiable` ;
- une région avec deux codes (Laâyoune) → colonne `RegionKeyStg`.

## Contenu du dépôt
- `Rapport-Sante-Maroc.pbix` — le rapport Power BI (à ouvrir avec Power BI Desktop)
- `power-query/` — les requêtes Power Query (M)
- `dax/` — les mesures et colonnes calculées DAX
- `captures/` — captures du tableau de bord

> La base SQL Server était locale : le nom du serveur a été remplacé par `localhost\SQLEXPRESS`.
