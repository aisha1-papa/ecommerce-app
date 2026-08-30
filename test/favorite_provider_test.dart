import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ecommerce_app/providers/favorites_provider.dart';

void main() {
late ProviderContainer container;

setUp(() async {
SharedPreferences.setMockInitialValues({});


container = ProviderContainer();

});

tearDown(() {
container.dispose();
});

test('ajouter un produit aux favoris', () async {
final notifier = container.read(favoritesProvider.notifier);


await notifier.toggleFavorite(1);

final favorites = container.read(favoritesProvider);

expect(favorites, contains(1));
expect(favorites.length, 1);


});

test('retirer un produit des favoris', () async {
final notifier = container.read(favoritesProvider.notifier);


await notifier.toggleFavorite(1);
await notifier.toggleFavorite(1);

final favorites = container.read(favoritesProvider);

expect(favorites, isEmpty);


});

test('ajouter plusieurs produits aux favoris', () async {
final notifier = container.read(favoritesProvider.notifier);


await notifier.toggleFavorite(1);
await notifier.toggleFavorite(2);
await notifier.toggleFavorite(3);

final favorites = container.read(favoritesProvider);

expect(favorites, containsAll([1, 2, 3]));
expect(favorites.length, 3);


});

test('vérifier si un produit est favori', () async {
final notifier = container.read(favoritesProvider.notifier);


await notifier.toggleFavorite(1);

expect(notifier.isFavorite(1), isTrue);
expect(notifier.isFavorite(2), isFalse);


});

test('supprimer un favori', () async {
final notifier = container.read(favoritesProvider.notifier);

await notifier.toggleFavorite(1);
await notifier.toggleFavorite(2);

await notifier.removeFavorite(1);

final favorites = container.read(favoritesProvider);

expect(favorites, isNot(contains(1)));
expect(favorites, contains(2));


});

test('supprimer tous les favoris', () async {
final notifier = container.read(favoritesProvider.notifier);


await notifier.toggleFavorite(1);
await notifier.toggleFavorite(2);

await notifier.clearFavorites();

final favorites = container.read(favoritesProvider);

expect(favorites, isEmpty);


});

test('les favoris sont persistés', () async {
final firstContainer = ProviderContainer();


final firstNotifier =
    firstContainer.read(favoritesProvider.notifier);

await firstNotifier.toggleFavorite(10);

firstContainer.dispose();

final secondContainer = ProviderContainer();

final secondNotifier =
    secondContainer.read(favoritesProvider.notifier);

// Le stockage mocké conserve la donnée.
await Future<void>.delayed(
  const Duration(milliseconds: 50),
);

expect(secondNotifier.isFavorite(10), isTrue);

secondContainer.dispose();


});
}
