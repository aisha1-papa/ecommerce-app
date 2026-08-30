import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ecommerce_app/providers/order_provider.dart';

void main() {
late ProviderContainer container;

setUp(() {
SharedPreferences.setMockInitialValues({});


container = ProviderContainer();


});

tearDown(() {
container.dispose();
});

test('la liste des commandes est vide au départ', () {
final orders = container.read(ordersProvider);


expect(orders, isEmpty);


});

test('ajouter une commande', () async {
final notifier = container.read(ordersProvider.notifier);


await notifier.addOrder(
  customerName: 'Jean Test',
  phone: '0102030405',
  address: '10 rue du Test',
  city: 'Paris',
  deliveryMethod: 'Livraison',
  total: 50.0,
);

final orders = container.read(ordersProvider);

expect(orders.length, 1);
expect(orders.first.customerName, 'Jean Test');
expect(orders.first.city, 'Paris');
expect(orders.first.total, 50.0);
expect(orders.first.status, 'En attente');


});

test('modifier le statut d’une commande', () async {
final notifier = container.read(ordersProvider.notifier);


await notifier.addOrder(
  customerName: 'Jean Test',
  phone: '0102030405',
  address: '10 rue du Test',
  city: 'Paris',
  deliveryMethod: 'Livraison',
  total: 50.0,
);

final orderId = container.read(ordersProvider).first.id;

await notifier.updateOrderStatus(
  orderId,
  'Expédiée',
);

final order = container.read(ordersProvider).first;

expect(order.status, 'Expédiée');


});

test('supprimer une commande', () async {
final notifier = container.read(ordersProvider.notifier);


await notifier.addOrder(
  customerName: 'Jean Test',
  phone: '0102030405',
  address: '10 rue du Test',
  city: 'Paris',
  deliveryMethod: 'Livraison',
  total: 50.0,
);

final orderId = container.read(ordersProvider).first.id;

await notifier.removeOrder(orderId);

final orders = container.read(ordersProvider);

expect(orders, isEmpty);


});

test('vider toutes les commandes', () async {
final notifier = container.read(ordersProvider.notifier);


await notifier.addOrder(
  customerName: 'Jean Test',
  phone: '0102030405',
  address: '10 rue du Test',
  city: 'Paris',
  deliveryMethod: 'Livraison',
  total: 50.0,
);

await notifier.addOrder(
  customerName: 'Marie Test',
  phone: '0607080910',
  address: '20 avenue du Test',
  city: 'Lyon',
  deliveryMethod: 'Retrait',
  total: 75.0,
);

await notifier.clearOrders();

final orders = container.read(ordersProvider);

expect(orders, isEmpty);


});

test('une nouvelle commande est placée en première position', () async {
final notifier = container.read(ordersProvider.notifier);


await notifier.addOrder(
  customerName: 'Jean Test',
  phone: '0102030405',
  address: '10 rue du Test',
  city: 'Paris',
  deliveryMethod: 'Livraison',
  total: 50.0,
);

await notifier.addOrder(
  customerName: 'Marie Test',
  phone: '0607080910',
  address: '20 avenue du Test',
  city: 'Lyon',
  deliveryMethod: 'Retrait',
  total: 75.0,
);

final orders = container.read(ordersProvider);

expect(orders.length, 2);
expect(orders.first.customerName, 'Marie Test');
expect(orders.last.customerName, 'Jean Test');


});
}
