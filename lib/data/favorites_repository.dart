import 'package:shared_preferences/shared_preferences.dart';

class FavoritesRepository {
static const String _favoritesKey = 'favorite_product_ids';

Future<Set<int>> loadFavorites() async {
final preferences = await SharedPreferences.getInstance();


final savedIds =
    preferences.getStringList(_favoritesKey) ?? [];

return savedIds.map(int.parse).toSet();


}

Future<void> saveFavorites(Set<int> favoriteIds) async {
final preferences = await SharedPreferences.getInstance();


await preferences.setStringList(
  _favoritesKey,
  favoriteIds.map((id) => id.toString()).toList(),
);

}

Future<void> clearFavorites() async {
final preferences = await SharedPreferences.getInstance();


await preferences.remove(_favoritesKey);


}
}
