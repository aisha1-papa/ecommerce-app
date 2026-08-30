import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';

void main() {
late ProviderContainer container;
late Product product;

setUp(() {
container = ProviderContainer();


product = const Product(
  id: 1,
  name: 'Produit test',
  description: 'Description du produit test',
  category: 'Test',
  price: 10.0,
  imageUrl: 'https://example.com/image.jpg',
);


});

tearDown(() {
container.dispose();
});

test('ajouter un produit au panier', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);

final cart = container.read(cartProvider);

expect(cart.length, 1);
expect(cart.first.product.id, product.id);
expect(cart.first.quantity, 1);


});

test('ajouter deux fois le même produit augmente la quantité', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);
notifier.addProduct(product);

final cart = container.read(cartProvider);

expect(cart.length, 1);
expect(cart.first.quantity, 2);


});

test('augmenter la quantité', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);
notifier.increaseQuantity(product);

final cart = container.read(cartProvider);

expect(cart.first.quantity, 2);


});

test('diminuer la quantité', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);
notifier.increaseQuantity(product);
notifier.decreaseQuantity(product);

final cart = container.read(cartProvider);

expect(cart.first.quantity, 1);


});

test('diminuer une quantité de 1 supprime le produit', () {
final notifier = container.read(cartProvider.notifier);

notifier.addProduct(product);
notifier.decreaseQuantity(product);

final cart = container.read(cartProvider);

expect(cart, isEmpty);


});

test('supprimer un produit du panier', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);
notifier.removeProduct(product);

final cart = container.read(cartProvider);

expect(cart, isEmpty);


});

test('vider complètement le panier', () {
final notifier = container.read(cartProvider.notifier);


notifier.addProduct(product);
notifier.clearCart();

final cart = container.read(cartProvider);

expect(cart, isEmpty);


});
}
