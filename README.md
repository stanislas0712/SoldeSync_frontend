# SoldeSync — Application mobile (Flutter)

Application mobile de suivi automatique des transactions Mobile Money et bancaires pour commerçants et gérants. Le frontend est développé en **Flutter**, le backend en **Django / Django REST Framework**.

Les transactions proviennent de deux sources :

1. **Source principale** — l'API marchande Orange Money notifie directement le backend (webhook serveur-à-serveur). L'application mobile récupère ensuite ces transactions via l'API REST.
2. **Source complémentaire** — l'application lit les SMS de transaction (Moov, banques, opérations 1xbet, ou comptes OM non marchands), les analyse, et les envoie au backend.

> L'application mobile **ne reçoit jamais le webhook** : celui-ci arrive directement sur Django. Flutter consomme l'API REST et, en complément, lit/parse les SMS du téléphone.

---

## Sommaire

- [Stack technique](#stack-technique)
- [Architecture](#architecture)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Configuration](#configuration)
- [Structure du projet](#structure-du-projet)
- [Lecture des SMS](#lecture-des-sms)
- [Authentification](#authentification)
- [Endpoints de l'API](#endpoints-de-lapi)
- [Modèles de données (côté client)](#modèles-de-données-côté-client)
- [Sécurité](#sécurité)

---

## Stack technique

| Élément | Technologie |
|---|---|
| Framework mobile | Flutter (Dart) |
| Lecture SMS | `another_telephony` |
| Base locale | `sqflite` ou `drift` |
| Appels réseau | `dio` |
| Stockage sécurisé | `flutter_secure_storage` |
| Authentification locale | `local_auth` (PIN / biométrie) |
| Graphiques | `fl_chart` |
| Backend | Django + DRF (JWT via `djangorestframework-simplejwt`) |

---

## Architecture

```
┌─────────────────────────┐         webhook          ┌────────────────────┐
│  API marchande Orange    │ ───────────────────────► │   Backend Django   │
│  Money (paiement reçu)   │   (serveur → serveur)    │   (DRF + JWT)      │
└─────────────────────────┘                          │                    │
                                                       │  - Webhook OM      │
┌─────────────────────────┐      POST transaction     │  - API REST        │
│   App Flutter (mobile)   │ ───────────────────────► │  - PostgreSQL      │
│                          │ ◄─────────────────────── │                    │
│  - Lecture/parse SMS     │     GET transactions      └────────────────────┘
│  - Tableau de bord       │     soldes, budgets...
│  - Base locale (offline) │
└─────────────────────────┘
```

L'app fonctionne hors-ligne grâce à une base locale, puis se synchronise avec le backend dès que la connexion est disponible.

---

## Prérequis

- Flutter SDK ≥ 3.x
- Dart ≥ 3.x
- Android SDK (compilation Android — l'application cible Android 8.0 / API 26 minimum)
- Un backend Django en cours d'exécution (local ou distant)

---

## Installation

```bash
# Cloner le dépôt
git clone <url-du-depot>
cd soldesync_mobile

# Installer les dépendances
flutter pub get

# Lancer en mode debug
flutter run
```

---

## Configuration

Créez un fichier `lib/config/env.dart` (non versionné) :

```dart
class Env {
  // URL de base du backend Django
  static const String apiBaseUrl = "https://api.soldesync.app/api/v1";

  // Timeout des requêtes (ms)
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 15000;
}
```

> Ne committez jamais les URLs de production ni les secrets. Utilisez `flutter_secure_storage` pour les jetons.

---

## Structure du projet

```
lib/
├── config/
│   └── env.dart                 # Configuration (URL API, timeouts)
├── core/
│   ├── api/
│   │   ├── api_client.dart      # Client Dio + intercepteur JWT
│   │   └── endpoints.dart       # Constantes des chemins d'API
│   ├── auth/
│   │   └── token_store.dart     # Stockage sécurisé des jetons
│   └── db/
│       └── local_db.dart        # Base locale (sqflite/drift)
├── features/
│   ├── auth/                    # Connexion, PIN/biométrie
│   ├── transactions/            # Liste, détail, parsing SMS
│   ├── accounts/                # Comptes et soldes
│   ├── categories/              # Catégorisation
│   ├── budgets/                 # Budgets et alertes
│   └── reports/                 # Export PDF/CSV
├── sms/
│   ├── sms_listener.dart        # Écoute temps réel + relecture inbox
│   └── sms_parser.dart          # Extraction type/montant/réf
└── main.dart
```

---

## Lecture des SMS

L'application écoute les SMS entrants **et** relit périodiquement la boîte de réception pour rattraper les SMS reçus pendant que l'app était fermée.

Permissions à déclarer dans `android/app/src/main/AndroidManifest.xml` :

```xml
<uses-permission android:name="android.permission.RECEIVE_SMS"/>
<uses-permission android:name="android.permission.READ_SMS"/>
```

Le parser identifie le service via l'expéditeur, puis pour les opérations 1xbet, compare la contrepartie au **compte marchand 1xbet** (liste fournie par le backend). Chaque transaction parsée est envoyée au backend via `POST /transactions/`.

> Les opérations passant par l'API marchande Orange Money ne sont **pas** lues via SMS : elles arrivent déjà sur le backend par webhook. Le parsing SMS sert aux flux complémentaires.

---

## Authentification

L'API utilise **JWT** (`djangorestframework-simplejwt`). Deux jetons :

- **access** — courte durée, envoyé dans l'en-tête `Authorization: Bearer <access>`.
- **refresh** — longue durée, sert à obtenir un nouvel `access` sans reconnexion.

Flux côté Flutter :

1. `POST /auth/login/` avec identifiants → récupère `access` + `refresh`.
2. Les jetons sont stockés via `flutter_secure_storage`.
3. Un intercepteur Dio ajoute `Authorization: Bearer <access>` à chaque requête.
4. Sur réponse `401`, l'intercepteur appelle `POST /auth/refresh/` puis rejoue la requête.
5. Si le refresh échoue → déconnexion et retour à l'écran de login.

L'accès à l'application elle-même est en plus protégé localement par **PIN ou biométrie** (`local_auth`).

---

## Endpoints de l'API

Base : `https://api.soldesync.app/api/v1`
Tous les endpoints (sauf authentification) exigent l'en-tête `Authorization: Bearer <access>`.

### Authentification

| Méthode | Endpoint | Description |
|---|---|---|
| `POST` | `/auth/login/` | Connexion. Corps : `{ "username", "password" }`. Retourne `access` + `refresh`. |
| `POST` | `/auth/refresh/` | Rafraîchit l'access. Corps : `{ "refresh" }`. Retourne un nouvel `access`. |
| `POST` | `/auth/logout/` | Invalide le refresh (blacklist). Corps : `{ "refresh" }`. |
| `GET` | `/auth/me/` | Profil de l'utilisateur connecté. |

### Comptes

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/accounts/` | Liste des comptes (OM marchand, Moov, banque, 1xbet) avec solde applicatif. |
| `POST` | `/accounts/` | Crée un compte. Corps : `{ "service", "libelle", "solde_initial", "devise" }`. |
| `GET` | `/accounts/{id}/` | Détail d'un compte. |
| `PATCH` | `/accounts/{id}/` | Met à jour un compte (hors solde initial verrouillé). |
| `POST` | `/accounts/{id}/unlock-balance/` | Déverrouille la modification du solde. Corps : `{ "balance_password" }`. |

### Transactions

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/transactions/` | Liste paginée. Filtres : `?account=&category=&source=&date_from=&date_to=`. |
| `POST` | `/transactions/` | Crée une transaction issue d'un **SMS** parsé (voir corps ci-dessous). |
| `GET` | `/transactions/{id}/` | Détail d'une transaction. |
| `PATCH` | `/transactions/{id}/` | Corrige une transaction (exige le mot de passe de solde — voir en-tête dédié). |
| `DELETE` | `/transactions/{id}/` | Supprime une transaction (exige le mot de passe de solde). |
| `POST` | `/transactions/bulk/` | Envoi groupé de transactions SMS (utile à l'import initial de l'inbox). |

**Corps attendu pour `POST /transactions/` (transaction SMS) :**

```json
{
  "account": 3,
  "source": "sms",
  "type_transaction": "envoi",
  "montant": 5000,
  "solde_sms": 12000,
  "reference": "OM240612.1430.A12345",
  "contrepartie": "70000000",
  "date_transaction": "2026-06-12T14:30:00Z",
  "sms_brut": "Vous avez transfere 5000 FCFA a ..."
}
```

> `reference` sert de clé d'idempotence : si elle existe déjà, le backend ignore le doublon (réponse `200` au lieu de `201`).
>
> Pour les opérations protégées (`PATCH`/`DELETE` touchant un solde), l'app envoie le mot de passe de solde via l'en-tête `X-Balance-Password: <mot_de_passe>`.

### Catégories

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/categories/` | Liste des catégories (par défaut + personnalisées). |
| `POST` | `/categories/` | Crée une catégorie. Corps : `{ "nom", "type", "couleur" }`. |
| `PATCH` | `/categories/{id}/` | Modifie une catégorie. |
| `DELETE` | `/categories/{id}/` | Supprime une catégorie personnalisée. |

### Budgets et alertes

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/budgets/` | Liste des budgets (global et par catégorie). |
| `POST` | `/budgets/` | Crée un budget. Corps : `{ "categorie", "periode", "plafond", "seuils" }`. |
| `PATCH` | `/budgets/{id}/` | Modifie un budget. |
| `DELETE` | `/budgets/{id}/` | Supprime un budget. |
| `GET` | `/alerts/` | Alertes générées (seuil atteint, opération inhabituelle). |

### Statistiques

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/stats/summary/` | Solde consolidé + solde par compte. |
| `GET` | `/stats/by-category/` | Dépenses par catégorie. Filtre : `?date_from=&date_to=`. |
| `GET` | `/stats/over-time/` | Entrées/sorties dans le temps. Filtre : `?granularity=day|week|month`. |

### Rapports

| Méthode | Endpoint | Description |
|---|---|---|
| `POST` | `/reports/pdf/` | Génère un rapport PDF sur une période. Corps : `{ "date_from", "date_to", "account" }`. |
| `POST` | `/reports/csv/` | Export CSV des transactions sur une période. |

### Règles de parsing (lecture seule, pour l'app)

| Méthode | Endpoint | Description |
|---|---|---|
| `GET` | `/parsing-rules/` | Règles à jour (expéditeurs, comptes marchands dont 1xbet, motifs). Permet de mettre à jour le parsing sans republier l'app. |

### Webhook marchand Orange Money (backend uniquement — pas appelé par Flutter)

| Méthode | Endpoint | Description |
|---|---|---|
| `POST` | `/webhooks/orange-money/` | Reçoit les notifications d'Orange. Signé/authentifié. **Non exposé à l'app mobile**, documenté ici pour référence. |

---

## Modèles de données (côté client)

```dart
class Transaction {
  final int id;
  final int accountId;
  final String source;          // "webhook" | "sms"
  final String typeTransaction; // reception, depot, retrait, envoi, achat_unite, depot_1xbet, retrait_1xbet
  final double montant;
  final double? soldeSms;       // solde annoncé par le SMS (affiché à part)
  final String reference;       // clé d'idempotence
  final String? contrepartie;
  final DateTime dateTransaction;
  final String? smsBrut;
  final int? categoryId;
}
```

> Rappel produit : le **solde applicatif** est calculé par l'app/le backend (solde initial ± transactions). Le **solde annoncé par le SMS** (`soldeSms`) est affiché séparément, à titre indicatif, sans corriger le solde applicatif.

---

## Sécurité

- Jetons stockés via `flutter_secure_storage` (jamais en clair).
- Communications backend exclusivement en **HTTPS**.
- Base locale chiffrée ; accès à l'app protégé par **PIN / biométrie**.
- Modifications touchant un solde protégées par un **mot de passe de solde dédié** (en-tête `X-Balance-Password`).
- Le contenu des SMS n'est transmis qu'avec le consentement de l'utilisateur.

---

*Ce README documente le frontend Flutter et le contrat d'API. La structure exacte des endpoints peut être ajustée lors de l'implémentation du backend Django.*