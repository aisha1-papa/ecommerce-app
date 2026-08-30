# 🛒 E-commerce App

Application mobile e-commerce développée avec **Flutter**, **Dart** et **Riverpod**.

Le projet a pour objectif de démontrer une architecture claire, la gestion d'état avec Riverpod, la persistance locale des données, la gestion des états asynchrones ainsi que la mise en place de tests automatisés et d'une CI avec GitHub Actions.

---

## ✨ Fonctionnalités

### 🛍️ Produits

* 📦 Catalogue de produits
* 🔎 Recherche de produits
* 🏷️ Filtrage par catégorie
* ↕️ Tri par prix croissant
* ↕️ Tri par prix décroissant
* 🔤 Tri par nom
* 📄 Affichage du détail d'un produit
* ⏳ Gestion de l'état de chargement
* ❌ Gestion des erreurs avec possibilité de réessayer

### 🛒 Panier

* ➕ Ajouter un produit
* ➖ Supprimer un produit
* 🔢 Augmenter ou diminuer les quantités
* 🗑️ Vider complètement le panier
* 💰 Calcul du contenu du panier

### ❤️ Favoris

* Ajouter ou retirer un produit des favoris
* Afficher les produits favoris
* Supprimer un favori
* Vider les favoris
* 💾 Persistance locale avec `SharedPreferences`

La persistance est séparée de la gestion d'état grâce à un `FavoritesRepository`.

### 📋 Commandes

* Création de commandes
* Affichage des commandes
* Suppression d'une commande
* Modification du statut d'une commande
* Suppression de toutes les commandes
* 💾 Persistance locale des commandes

La gestion de la persistance est réalisée avec un `OrdersRepository`.

### 👤 Profil

* Profil utilisateur fictif
* Affichage du nom
* Affichage de l'adresse e-mail
* Navigation dédiée vers le profil

---

## 🧭 Navigation

L'application utilise `NavigationBar` de Material 3 avec cinq sections principales :

**Accueil · Favoris · Panier · Commandes · Profil**

---

## 🏗️ Architecture

Le projet sépare les responsabilités entre les modèles, les données, les providers et l'interface utilisateur.

```text
lib/
├── main.dart
│
├── data/
│   ├── product_repository.dart
│   ├── favorites_repository.dart
│   └── orders_repository.dart
│
├── models/
│   └── product.dart
│
├── providers/
│   ├── product_provider.dart
│   ├── cart_provider.dart
│   ├── favorite_provider.dart
│   ├── order_provider.dart
│   └── profile_provider.dart
│
├── screens/
│   ├── main_screen.dart
│   ├── product_list_screen.dart
│   ├── product_detail_screen.dart
│   ├── favorites_screen.dart
│   ├── cart_screen.dart
│   ├── orders_screen.dart
│   ├── order_screen.dart
│   └── profile_screen.dart
│
└── widgets/
```

### Séparation des responsabilités

* **Models** : représentent les données de l'application.
* **Repositories** : gèrent l'accès aux données et la persistance.
* **Providers** : gèrent l'état et la logique métier avec Riverpod.
* **Screens** : affichent l'interface utilisateur.
* **Widgets** : contiennent les composants réutilisables.

La logique de persistance n'est pas directement implémentée dans les widgets.

---

## 🔄 Riverpod

Le projet utilise plusieurs providers Riverpod afin de séparer la logique métier de l'interface.

### `productsProvider`

Utilise `FutureProvider` pour récupérer les produits depuis le `ProductRepository`.

### `cartProvider`

Gère le panier et les quantités des produits.

### `favoritesProvider`

Gère les favoris et utilise `FavoritesRepository` pour leur persistance locale.

### `ordersProvider`

Gère les commandes et utilise `OrdersRepository` pour leur persistance locale.

### `profileProvider`

Fournit les informations du profil utilisateur fictif.

---

## ⏳ Gestion des états asynchrones

Les données asynchrones utilisent notamment :

* `FutureProvider`
* `AsyncValue`

Les différents états sont pris en compte dans l'interface :

```text
Loading → affichage d'un indicateur
Data    → affichage des produits
Error   → message d'erreur + bouton Réessayer
```

---

## 💾 Persistance locale

Les favoris et les commandes sont sauvegardés localement avec :

```text
SharedPreferences
```

La persistance est encapsulée dans des repositories dédiés :

```text
FavoritesRepository
OrdersRepository
```

Cette séparation facilite la maintenance et les tests.

---

## 🧪 Tests

Le projet contient des tests automatisés pour vérifier la logique principale de l'application.

Les tests couvrent notamment :

* panier
* favoris
* commandes
* persistance des favoris
* ajout et suppression des éléments
* modification des quantités

L'ensemble des tests doit être exécuté avec :

```bash
flutter test
```

---

## 🔍 Analyse du code

L'analyse statique du projet peut être effectuée avec :

```bash
flutter analyze
```

Le projet est configuré pour respecter les bonnes pratiques et conventions Flutter/Dart.

---

## ⚙️ CI/CD

Le projet utilise **GitHub Actions** pour automatiser les vérifications.

Le workflow se trouve dans :

```text
.github/
└── workflows/
    └── flutter.yml
```

À chaque modification poussée sur la branche `main`, la CI :

1. récupère le projet ;
2. installe Flutter ;
3. installe les dépendances ;
4. lance `flutter analyze` ;
5. lance `flutter test`.

Cela permet de détecter automatiquement les erreurs avant de poursuivre le développement.

---

## 🛠️ Technologies utilisées

* **Flutter**
* **Dart**
* **Riverpod**
* **flutter_riverpod**
* **SharedPreferences**
* **Material 3**
* **GitHub Actions**

---

## 🚀 Installation

Cloner le projet :

```bash
git clone <URL_DU_REPOSITORY>
```

Se placer dans le projet :

```bash
cd ecommerce_app
```

Installer les dépendances :

```bash
flutter pub get
```

Lancer l'application :

```bash
flutter run
```

---

## 🧪 Vérification du projet

Avant de pousser des modifications :

```bash
flutter analyze
flutter test
```

Les deux commandes doivent se terminer sans erreur.

---

## 🎯 Objectif du projet

Ce projet constitue une démonstration pratique du développement d'une application e-commerce Flutter moderne.

Il met particulièrement en avant :

* la gestion d'état avec Riverpod ;
* la séparation des responsabilités ;
* la persistance locale ;
* la gestion des états asynchrones ;
* la gestion des erreurs ;
* les tests automatisés ;
* l'analyse statique ;
* l'intégration continue avec GitHub Actions.
