
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Order {
  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String city;
  final String deliveryMethod;
  final double total;
  final DateTime date;
  final String status;

  const Order({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.city,
    required this.deliveryMethod,
    required this.total,
    required this.date,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'phone': phone,
      'address': address,
      'city': city,
      'deliveryMethod': deliveryMethod,
      'total': total,
      'date': date.toIso8601String(),
      'status': status,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      customerName: map['customerName'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      city: map['city'] as String,
      deliveryMethod: map['deliveryMethod'] as String,
      total: (map['total'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),

      // Compatible avec les anciennes commandes
      status: map['status'] as String? ?? 'En attente',
    );
  }

  Order copyWith({
    String? status,
  }) {
    return Order(
      id: id,
      customerName: customerName,
      phone: phone,
      address: address,
      city: city,
      deliveryMethod: deliveryMethod,
      total: total,
      date: date,
      status: status ?? this.status,
    );
  }
}

final ordersProvider =
    NotifierProvider<OrdersNotifier, List<Order>>(
  OrdersNotifier.new,
);

class OrdersNotifier extends Notifier<List<Order>> {
  static const String _ordersKey = 'orders';

  @override
  List<Order> build() {
    _loadOrders();
    return [];
  }

  Future<void> _loadOrders() async {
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

    state = orders;
  }

  Future<void> addOrder({
    required String customerName,
    required String phone,
    required String address,
    required String city,
    required String deliveryMethod,
    required double total,
  }) async {
    final order = Order(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      customerName: customerName,
      phone: phone,
      address: address,
      city: city,
      deliveryMethod: deliveryMethod,
      total: total,
      date: DateTime.now(),

      // Nouveau statut par défaut
      status: 'En attente',
    );

    state = [
      order,
      ...state,
    ];

    await _saveOrders();
  }

  Future<void> updateOrderStatus(
    String orderId,
    String newStatus,
  ) async {
    state = state.map((order) {
      if (order.id == orderId) {
        return order.copyWith(
          status: newStatus,
        );
      }

      return order;
    }).toList();

    await _saveOrders();
  }

  Future<void> _saveOrders() async {
    final preferences =
        await SharedPreferences.getInstance();

    final savedOrders = state.map((order) {
      return jsonEncode(order.toMap());
    }).toList();

    await preferences.setStringList(
      _ordersKey,
      savedOrders,
    );
  }

  Future<void> removeOrder(String orderId) async {
    state = state
        .where(
          (order) => order.id != orderId,
        )
        .toList();

    await _saveOrders();
  }

  Future<void> clearOrders() async {
    state = [];

    final preferences =
        await SharedPreferences.getInstance();

    await preferences.remove(_ordersKey);
  }
}

