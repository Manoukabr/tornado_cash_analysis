# Tornado Cash — Impact des Sanctions OFAC sur l'Activité On-Chain (2021–2026)

> Analyse empirique de la résilience d'un protocole de confidentialité décentralisé face aux chocs réglementaires.

---

## Rapport complet

| Format | Lien |
|---|---|
| 📄 Google Docs | [Lire le rapport complet](https://docs.google.com/document/d/1Fl6rX5Hi-JZ-NRDonAZbZ3L3CdT8J294ACS1lXJSNY0/edit?usp=sharing) |
| 📥 PDF | [`/rapport/Crypto Data Analytics - Notes & Strategie X.pdf`](tornado_cash_analysis/rapport/Crypto%20Data%20Analytics%20-%20Notes%20%26%20Strategie%20X.pdf) |

---

## Résumé

Ce projet examine l'évolution de l'activité on-chain des quatre pools ETH Classic de Tornado Cash sur Ethereum Mainnet entre août 2021 et octobre 2026 — soit **62 mois** couvrant trois régimes réglementaires distincts.

| Période | Dates | Statut |
|---|---|---|
| P1 | 08/08/2021 → 08/08/2022 | Avant sanctions — baseline |
| P2 | 08/08/2022 → 21/03/2025 | Sous sanctions OFAC |
| P3 | 21/03/2025 → 01/10/2026 | Après levée des sanctions |

**Résultats clés :**

- Chute de **−77,6 %** du rythme mensuel de transactions après les sanctions (P1 → P2)
- Flux résiduels persistants pendant P2 ≈ 2 700 tx/mois → preuve de la résilience technique du protocole
- Rebond de **+97,0 %** du nombre de transactions après la levée (P2 → P3)
- P3 dépasse P1 en transactions (**+15,7 %**) mais reste en retrait en volume ETH nominal (**−26,7 %**) → modification structurelle des usages

---

## Stack technique

| Outil | Usage |
|---|---|
| **Google BigQuery** | Extraction des logs Ethereum (`crypto_ethereum.logs`) |
| **SQL** | Requêtes d'extraction par période et par pool |
| **Google Sheets** | Nettoyage, normalisation et structuration des données |
| **Looker Studio** | Tableau de bord interactif et visualisations |
| **Google Docs** | Rédaction et mise en forme du rapport |

---

## Données

Extraites depuis la table publique BigQuery :

```
bigquery-public-data.crypto_ethereum.logs
```

**Contrats analysés (Ethereum Mainnet) :**

```
Pool 0,1 ETH  →  0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc
Pool 1 ETH    →  0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936
Pool 10 ETH   →  0x910cbd523d972eb0a6f4cae4618ad62622b39dbf
Pool 100 ETH  →  0xa160cdab225685da1d56aa342ad8841c3b53f291
```

> Le fichier consolidé dépasse la limite GitHub (25 MB).  
> Il est disponible en téléchargement sur Google Drive :

📊 [Télécharger Tornado_Cash_Global.xlsx](https://docs.google.com/spreadsheets/d/1V6G47AFl8Q03-MCTyrMfR89sIfYkgtJxzS1WaaqJYGE/edit?usp=sharing)


**Variables principales :**

| Variable | Type | Description |
|---|---|---|
| `transaction_hash` | Identifiant | Hash unique de la transaction |
| `block_timestamp` | Temporel | Horodatage du bloc |
| `address` | Catégoriel | Adresse du contrat (pool) |
| `event_topic` | Catégoriel | Type d'événement : deposit / withdrawal / other |
| `Volum_ETH` | Quantitatif | Volume nominal calculé selon la dénomination du pool |

---

## Requêtes SQL

> Les trois requêtes complètes sont disponibles dans le dossier [`/sql`](./sql/).

### Structure commune

```sql
SELECT
    block_timestamp,
    transaction_hash,
    address,
    topics[SAFE_OFFSET(0)] AS event_topic
FROM `bigquery-public-data.crypto_ethereum.logs`
WHERE address IN (
    '0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc',
    '0x47ce0c6ed5b0ce3d3a51fdb1c52dc66a7c3c2936',
    '0x910cbd523d972eb0a6f4cae4618ad62622b39dbf',
    '0xa160cdab225685da1d56aa342ad8841c3b53f291'
)
AND block_timestamp >= 'DEBUT_PERIODE'
AND block_timestamp <  'FIN_PERIODE'
ORDER BY block_timestamp ASC;
```

---

## Résultats

### Vue d'ensemble — 62 mois

| Indicateur | Valeur |
|---|---|
| Transactions distinctes totales | **398 131** |
| Volume nominal cumulé | **7 513 658,8 ETH** |
| Moyenne mensuelle — transactions | 6 416,34 |
| Moyenne mensuelle — volume | 121 188,05 ETH |

### Comparaison par période (normalisée)

| Indicateur | P1 — 12 mois | P2 — 31,4 mois | P3 — 18,3 mois |
|---|---|---|---|
| Transactions totales | 145 101 | 85 193 | 167 837 |
| Volume nominal (ETH) | 3 140 671,8 | 2 071 420,1 | 2 301 566,9 |
| Rythme mensuel (tx/mois) | ≈ 12 092 | ≈ 2 713 | ≈ 9 171 |
| Rythme mensuel (ETH/mois) | ≈ 261 723 | ≈ 65 969 | ≈ 125 769 |
| Variation vs P1 | Référence | **−77,6 %** | **+238 %** |

### Dashboard Looker Studio

> Captures disponibles dans [`/dashboard/`](tornado_cash_analysis/dashboard/)

**Vue d'ensemble du protocole (2021–2026)**

![Vue d'ensemble 1](tornado_cash_analysis/dashboard/vue_ensemble_1.png)
![Vue d'ensemble 2](tornado_cash_analysis/dashboard/vue_ensemble_2.png)

**Par période**

![Période 1 — Avant sanctions](tornado_cash_analysis/dashboard/periode_1.png)
![Période 2 — Pendant sanctions](tornado_cash_analysis/dashboard/periode_2.png)
![Période 3 — Après levée](tornado_cash_analysis/dashboard/periode_3.png)

---

## Hypothèse principale (H1)

> Les sanctions de l'OFAC du 8 août 2022 et leur levée le 21 mars 2025 sont associées à des changements observables dans l'activité on-chain des quatre pools ETH Classic de Tornado Cash.

**Statut : ✅ Partiellement confirmée sur le plan descriptif**

Les variations observées sont cohérentes avec les événements réglementaires. La période P2 coïncide toutefois avec le bear market 2022–2023 et une contraction générale de l'activité Ethereum — l'analyse établit une **corrélation temporelle forte**, sans pouvoir isoler un lien de causalité exclusive.

---

## Limites méthodologiques

- **Périmètre restreint** : 4 pools ETH Classic uniquement — hors USDC, USDT, DAI, WBTC et déploiements L2
- **Volume nominal calculé** : estimé à partir des dénominations fixes, non mesuré directement
- **Absence d'appariement déterministe** : impossible d'associer une adresse de dépôt à une adresse de retrait
- **Facteurs exogènes non contrôlés** : cycles de marché, migration Layer 2, évolution de l'écosystème Ethereum

---

## Structure du repo

```
TornadoCash_analysis/
│
├── README.md
│
├── rapport/
│   └── Crypto Data Analytics - Notes & Strategie X.pdf
│
├── sql/
│   ├── query_p1_avant_sanctions.sql
│   ├── query_p2_pendant_sanctions.sql
│   └── query_p3_apres_sanctions.sql
│
├── data/
│   └── Tornado_Cash_Global.xlsx
│
└── dashboard/
    ├── vue_ensemble_1.png
    ├── vue_ensemble_2.png
    ├── periode_1.png
    ├── periode_2.png
    └── periode_3.png
```

---

## Références

- [OFAC — Désignation Tornado Cash (08/08/2022)](https://ofac.treasury.gov/recent-actions/20220808)
- [Van Loon v. Department of the Treasury — 5th Circuit](https://law.justia.com/cases/federal/appellate-courts/ca5/23-50669)
- [Federal Reserve Bank of New York — Staff Report SR1112](https://newyorkfed.org/medialibrary/media/research/staff_reports/sr1112.pdf)
- [Wikipedia — Tornado Cash](https://fr.wikipedia.org/wiki/Tornado_Cash)
- [BigQuery Public Dataset — crypto_ethereum](https://console.cloud.google.com/bigquery?p=bigquery-public-data&d=crypto_ethereum)
- [arxiv — Tornado Cash Analysis](https://arxiv.org/abs/2510.09433)
