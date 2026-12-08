import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../widgets/payment_tile.dart';

// Shows one payment. Returns true to the previous
// screen if the user deletes it.
class PaymentDetailsScreen extends StatelessWidget {
  final Payment payment;

  const PaymentDetailsScreen({super.key, required this.payment});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(payment.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Icon(iconFor(payment.category), size: 40),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            formatIqd(payment.amount),
            textAlign: TextAlign.center,
            style: text.headlineMedium,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Category'),
            subtitle: Text(payment.category),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Date'),
            subtitle: Text(formatDate(payment.date)),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Delete payment'),
            onPressed: () {
              Navigator.pop(context, true); // send back "true"
            },
          ),
        ],
      ),
    );
  }
}
