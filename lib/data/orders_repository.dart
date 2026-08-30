import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../providers/order_provider.dart';

class OrdersRepository {
static const String _ordersKey = 'orders';

Future<List<Order>> loadOrders() async {
final preferences =
await SharedPreferences.getInstance();


final savedOrders =
    preferences.getStringList(_ordersKey) ?? [];

final orders = <Order>[];

for (final orderString in savedOrders) {
  try {
    final decoded = jsonDecode(orderString);

    if (decoded is Map<String, dynamic>) {
      orders.add(Order.fromMap(decoded));
    }
  } catch (_) {
    // Ignore les commandes invalides.
  }
}

return orders;


}

Future<void> saveOrders(List<Order> orders) async {
final preferences =
await SharedPreferences.getInstance();


final savedOrders = orders.map((order) {
  return jsonEncode(order.toMap());
}).toList();

await preferences.setStringList(
  _ordersKey,
  savedOrders,
);


}

Future<void> clearOrders() async {
final preferences =
await SharedPreferences.getInstance();


await preferences.remove(_ordersKey);


}
}
