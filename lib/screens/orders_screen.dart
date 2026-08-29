
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/order_provider.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day/$month/$year à $hour:$minute';
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'Confirmée':
        return Colors.blue;

      case 'Expédiée':
        return Colors.orange;

      case 'Livrée':
        return Colors.green;

      case 'Annulée':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status) {
      case 'Confirmée':
        return Icons.check_circle_outline;

      case 'Expédiée':
        return Icons.local_shipping_outlined;

      case 'Livrée':
        return Icons.done_all;

      case 'Annulée':
        return Icons.cancel_outlined;

      default:
        return Icons.schedule;
    }
  }

  void showStatusDialog(
    BuildContext context,
    WidgetRef ref,
    Order order,
  ) {
    const statuses = [
      'En attente',
      'Confirmée',
      'Expédiée',
      'Livrée',
      'Annulée',
    ];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Modifier le statut'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: statuses.map((status) {
              final color = getStatusColor(status);
              final icon = getStatusIcon(status);

              return ListTile(
                leading: Icon(
                  icon,
                  color: color,
                ),
                title: Text(status),
                trailing: order.status == status
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context)
                            .colorScheme
                            .primary,
                      )
                    : null,
                onTap: () async {
                  await ref
                      .read(ordersProvider.notifier)
                      .updateOrderStatus(
                        order.id,
                        status,
                      );

                  if (dialogContext.mounted) {
                    Navigator.of(dialogContext).pop();
                  }

                  if (context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          'Statut mis à jour : $status',
                        ),
                      ),
                    );
                  }
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Annuler'),
            ),
          ],
        );
      },
    );
  }

  void confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Order order,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer la commande ?'),
          content: Text(
            'Voulez-vous vraiment supprimer la commande '
            '#${order.id.substring(order.id.length - 6)} ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Annuler'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () async {
                await ref
                    .read(ordersProvider.notifier)
                    .removeOrder(order.id);

                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }

                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Commande supprimée.',
                      ),
                    ),
                  );
                }
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes commandes'),
        centerTitle: true,
      ),
      body: orders.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Aucune commande',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Vos commandes apparaîtront ici.',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                final statusColor =
                    getStatusColor(order.status);

                final statusIcon =
                    getStatusIcon(order.status);

                return Card(
                  margin: const EdgeInsets.only(
                    bottom: 14,
                  ),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          Theme.of(context)
                              .colorScheme
                              .primaryContainer,
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        color: Theme.of(context)
                            .colorScheme
                            .primary,
                      ),
                    ),
                    title: Text(
                      'Commande #${order.id.substring(order.id.length - 6)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding:
                          const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            formatDate(order.date),
                          ),
                          const SizedBox(height: 6),
                          _StatusBadge(
                            status: order.status,
                            color: statusColor,
                            icon: statusIcon,
                          ),
                        ],
                      ),
                    ),
                    trailing: Text(
                      '${order.total.toStringAsFixed(2)} €',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context)
                            .colorScheme
                            .primary,
                      ),
                    ),
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(
                          20,
                          0,
                          20,
                          20,
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Divider(),

                            const SizedBox(height: 10),

                            const Text(
                              'Statut de la commande',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 12),

                            InkWell(
                              borderRadius:
                                  BorderRadius.circular(12),
                              onTap: () {
                                showStatusDialog(
                                  context,
                                  ref,
                                  order,
                                );
                              },
                              child: Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.all(
                                  14,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: statusColor
                                      .withValues(
                                    alpha: 0.10,
                                  ),
                                  borderRadius:
                                      BorderRadius
                                          .circular(12),
                                  border: Border.all(
                                    color: statusColor
                                        .withValues(
                                      alpha: 0.30,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      statusIcon,
                                      color: statusColor,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        order.status,
                                        style: TextStyle(
                                          color:
                                              statusColor,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.edit_outlined,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              'Informations',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 12),

                            _InfoRow(
                              icon:
                                  Icons.person_outline,
                              label: 'Client',
                              value:
                                  order.customerName,
                            ),

                            _InfoRow(
                              icon: Icons.phone_outlined,
                              label: 'Téléphone',
                              value: order.phone,
                            ),

                            _InfoRow(
                              icon: Icons
                                  .location_on_outlined,
                              label: 'Adresse',
                              value:
                                  '${order.address}, ${order.city}',
                            ),

                            _InfoRow(
                              icon: Icons
                                  .local_shipping_outlined,
                              label: 'Livraison',
                              value:
                                  order.deliveryMethod,
                            ),

                            const SizedBox(height: 12),

                            Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.all(
                                14,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                                borderRadius:
                                    BorderRadius
                                        .circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                children: [
                                  const Text(
                                    'Total',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${order.total.toStringAsFixed(2)} €',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight:
                                          FontWeight.bold,
                                      color: Theme.of(
                                        context,
                                      )
                                          .colorScheme
                                          .primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  confirmDelete(
                                    context,
                                    ref,
                                    order,
                                  );
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                label: const Text(
                                  'Supprimer la commande',
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;
  final IconData icon;

  const _StatusBadge({
    required this.status,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            status,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: Theme.of(context)
                .colorScheme
                .primary,
          ),
          const SizedBox(width: 10),
          Text(
            '$label : ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

