import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../services/rates_service.dart';

// Shows the total in other currencies, using live rates.
class RatesScreen extends StatefulWidget {
  final int total;

  const RatesScreen({super.key, required this.total});

  @override
  State<RatesScreen> createState() => _RatesScreenState();
}

class _RatesScreenState extends State<RatesScreen> {
  final RatesService _service = RatesService();
  late Future<Map<String, double>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.fetchRates(); // start the download once
  }

  void _retry() {
    setState(() {
      _future = _service.fetchRates();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('In other currencies'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _retry),
        ],
      ),
      body: FutureBuilder<Map<String, double>>(
        future: _future,
        builder: (context, snapshot) {
          // 1. Still waiting for the server
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Something went wrong (no internet, server error ...)
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 48),
                  const SizedBox(height: 8),
                  const Text('Could not load the rates.'),
                  Text('${snapshot.error}', textAlign: TextAlign.center),
                  TextButton(onPressed: _retry, child: const Text('Retry')),
                ],
              ),
            );
          }
          // 3. We have the data
          final rates = snapshot.data!;
          final now = DateTime.now();
          final hh = now.hour.toString().padLeft(2, '0');
          final mm = now.minute.toString().padLeft(2, '0');
          return ListView(
            children: [
              ListTile(title: Text('Updated $hh:$mm')),
              ListTile(
                title: const Text('Total paid'),
                trailing: Text(formatIqd(widget.total)),
              ),
              const Divider(),
              for (final code in rates.keys)
                ListTile(
                  leading: const Icon(Icons.currency_exchange),
                  title: Text(code),
                  subtitle: Text('1 IQD = ${rates[code]} $code'),
                  trailing: Text(
                    (widget.total * rates[code]!).toStringAsFixed(2),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}