import 'package:flutter/material.dart';
import '../models/payment.dart';

// One row in the payment list.
class PaymentTile extends StatelessWidget {
  final Payment payment;
  final VoidCallback onTap;

  const PaymentTile({
    super.key,
    required this.payment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(iconFor(payment.category)),
      ),
      title: Text(payment.title),
      subtitle: Text(
          '${payment.category} · ${formatDate(payment.date)}'),
      trailing: Text(
        formatIqd(payment.amount),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onTap: onTap,
    );
  }
}

// Picks an icon for each category.
IconData iconFor(String category) {
  switch (category) {
    case 'Generator':
      return Icons.power;
    case 'Mains':
      return Icons.electrical_services;
    case 'Fuel':
      return Icons.local_gas_station;
    case 'Repairs':
      return Icons.build;
    default:
      return Icons.payments;
  }
}
