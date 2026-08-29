import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider =
NotifierProvider<FavoritesNotifier, Set<int>>(
FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<Set<int>> {
static const String _favoritesKey = 'favorite_product_ids';

@override
Set<int> build() {
_loadFavorites();
return {};
}

Future<void> _loadFavorites() async {
final preferences = await SharedPreferences.getInstance();


final savedIds = preferences.getStringList(_favoritesKey) ?? [];

state = savedIds.map(int.parse).toSet();


}

Future<void> toggleFavorite(int productId) async {
final updatedFavorites = {...state};


if (updatedFavorites.contains(productId)) {
  updatedFavorites.remove(productId);
} else {
  updatedFavorites.add(productId);
}

state = updatedFavorites;

final preferences = await SharedPreferences.getInstance();

await preferences.setStringList(
  _favoritesKey,
  state.map((id) => id.toString()).toList(),
);


}

bool isFavorite(int productId) {
return state.contains(productId);
}

Future<void> removeFavorite(int productId) async {
final updatedFavorites = {...state};
updatedFavorites.remove(productId);


state = updatedFavorites;

final preferences = await SharedPreferences.getInstance();

await preferences.setStringList(
  _favoritesKey,
  state.map((id) => id.toString()).toList(),
);


}

Future<void> clearFavorites() async {
state = {};


final preferences = await SharedPreferences.getInstance();

await preferences.remove(_favoritesKey);


}
}
