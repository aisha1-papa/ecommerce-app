# E-commerce App

Application mobile e-commerce développée avec **Flutter** et **Riverpod**.

## Fonctionnalités

* 📦 Catalogue de produits
* 🔎 Affichage de la liste des produits
* 📄 Détail d'un produit
* 🛒 Ajout et suppression des produits du panier
* 🔢 Modification des quantités dans le panier
* ❤️ Gestion des favoris
* 💾 Persistance locale des favoris
* 📋 Gestion des commandes
* 👤 Profil utilisateur fictif
* 🔍 Filtrage des produits
* ↕️ Tri des produits
* ⏳ États de chargement
* ❌ Gestion des erreurs
* 🔄 Gestion des données asynchrones avec `AsyncValue`

## Technologies utilisées

* **Flutter**
* **Dart**
* **Riverpod**
* `FutureProvider`
* `AsyncValue`
* Données mockées / API selon la fonctionnalité

## Architecture

Le projet est organisé afin de séparer les différentes responsabilités.

```text
lib/
├── main.dart
├── models/
│   └── product.dart
├── providers/
│   ├── cart_provider.dart
│   ├── favorite_provider.dart
│   ├── order_provider.dart
│   ├── product_provider.dart
│   └── profile_provider.dart
├── screens/
│   ├── cart_screen.dart
│   ├── favorites_screen.dart
│   ├── main_screen.dart
│   ├── order_screen.dart
│   ├── orders_screen.dart
│   ├── product_details_screen.dart
│   ├── product_list_screen.dart
│   └── profile_screen.dart
└── widgets/
```

## Providers Riverpod

### Product Provider

Gère les données et le chargement des produits.

### Cart Provider

Gère le panier :

* ajout d'un produit
* suppression d'un produit
* modification des quantités

### Favorite Provider

Gère les produits favoris et leur persistance locale.

### Order Provider

Gère les commandes de l'utilisateur.

### Profile Provider

Fournit les informations du profil utilisateur fictif.

## Gestion des états

L'application utilise Riverpod pour gérer les états et séparer la logique métier de l'interface utilisateur.

Les données asynchrones utilisent notamment `FutureProvider` et `AsyncValue` afin de gérer :

* l'état de chargement
* les données disponibles
* les erreurs

## Interface utilisateur

L'application utilise les composants Material 3 de Flutter, notamment :

* `NavigationBar`
* `Scaffold`
* `AppBar`
* `Card`
* `ListView`
* `GridView`

La navigation principale permet d'accéder rapidement aux différentes sections :

**Accueil · Favoris · Panier · Commandes · Profil**

## Installation

Cloner le projet puis installer les dépendances :

```bash
flutter pub get
```

Lancer l'application :

```bash
flutter run
```

## Objectif du projet

Ce projet a pour objectif de démontrer la création d'une application e-commerce Flutter utilisant **Riverpod** pour la gestion d'état, avec une architecture séparant l'interface utilisateur, les modèles et la logique de gestion des données.
