import '../models/product.dart';

class ProductRepository {
Future<List<Product>> getProducts() async {
await Future.delayed(const Duration(seconds: 1));


return const [
  Product(
    id: 1,
    name: 'iPhone 15',
    description: 'Smartphone Apple avec écran haute qualité.',
    category: 'Téléphones',
    price: 799.99,
    imageUrl:
        'https://images.unsplash.com/photo-1591337676887-a217a6970a8a',
  ),
  Product(
    id: 2,
    name: 'MacBook Air',
    description: 'Ordinateur portable léger et performant.',
    category: 'Ordinateurs',
    price: 1199.99,
    imageUrl:
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
  ),
  Product(
    id: 3,
    name: 'AirPods Pro',
    description: 'Écouteurs sans fil avec réduction de bruit.',
    category: 'Audio',
    price: 249.99,
    imageUrl:
        'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434',
  ),
  Product(
    id: 4,
    name: 'Apple Watch',
    description: 'Montre connectée pour suivre votre activité.',
    category: 'Montres',
    price: 399.99,
    imageUrl:
        'https://images.unsplash.com/photo-1546868871-7041f2a55e12',
  ),
  Product(
    id: 5,
    name: 'Samsung Galaxy S24',
    description: 'Smartphone Android puissant avec excellent appareil photo.',
    category: 'Téléphones',
    price: 699.99,
    imageUrl:
        'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf',
  ),
  Product(
    id: 6,
    name: 'Casque Sony',
    description: 'Casque audio confortable avec réduction de bruit.',
    category: 'Audio',
    price: 349.99,
    imageUrl:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
  ),
];


}
}
