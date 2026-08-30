import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/favorites_repository.dart';

final favoritesRepositoryProvider =
Provider<FavoritesRepository>((ref) {
return FavoritesRepository();
});

final favoritesProvider =
NotifierProvider<FavoritesNotifier, Set<int>>(
FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<Set<int>> {
late final FavoritesRepository _repository;

@override
Set<int> build() {
_repository = ref.read(favoritesRepositoryProvider);


_loadFavorites();

return {};


}

Future<void> _loadFavorites() async {
final savedFavorites =
await _repository.loadFavorites();


state = savedFavorites;


}

Future<void> toggleFavorite(int productId) async {
final updatedFavorites = {...state};

if (updatedFavorites.contains(productId)) {
  updatedFavorites.remove(productId);
} else {
  updatedFavorites.add(productId);
}

state = updatedFavorites;

await _repository.saveFavorites(state);


}

bool isFavorite(int productId) {
return state.contains(productId);
}

Future<void> removeFavorite(int productId) async {
final updatedFavorites = {...state};


updatedFavorites.remove(productId);

state = updatedFavorites;

await _repository.saveFavorites(state);


}

Future<void> clearFavorites() async {
state = {};


await _repository.clearFavorites();

}
}
