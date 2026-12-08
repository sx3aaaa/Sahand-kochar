import 'package:flutter/material.dart';

// Opened with the named route '/about'.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bolt, size: 72),
            const SizedBox(height: 12),
            Text('GenTrack', style: text.headlineMedium),
            const Text('Version 0.6'),
            const SizedBox(height: 12),
            const Text('Track your electricity costs.'),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
