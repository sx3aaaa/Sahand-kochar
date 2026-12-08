import 'package:flutter/material.dart';
import '../models/payment.dart';
import 'payment_tile.dart';

class PaymentList extends StatelessWidget {
  final List<Payment> payments;
  final ValueChanged<Payment> onTap;
  final ValueChanged < Payment> ondelete;


  const PaymentList({
    super.key,
    required this.payments,
    required this.onTap,
    required this.ondelete
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Recent payments',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: payments.isEmpty
              ? const Center(child: Text('No payments yet'))
              : ListView.builder(
                  itemCount: payments.length,
                  itemBuilder: (context, index) {
                    final e = payments[index];

                    return Dismissible(key: ObjectKey(e),
                    direction: DismissDirection.horizontal,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 24),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) => ondelete(e),
                     child:
                    PaymentTile(
                      payment: e,
                      onTap: () => onTap(e),
                    ));
                  },
                ),
        ),
      ],
    );
  }
}