import 'package:flutter/material.dart';

int globalCounter = 0;
final startedAt = DateTime.now();

class Probe extends StatefulWidget {
  const Probe({super.key});

  static int staticCounter = 0;

  @override
  State<Probe> createState() => _ProbeState();
}

class _ProbeState extends State<Probe> {
  int stateCounter = 0;
  late final String initStamp;

  @override
  void initState() {
    super.initState();
    initStamp = TimeOfDay.now().toString();
    debugPrint('initState at $initStamp');
  }

  void _tap() {
    setState(() {
      stateCounter++;
      Probe.staticCounter++;
      globalCounter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('Probe.build');

    return Scaffold(
      appBar: AppBar(title: const Text('Counter Probe')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('stateCounter: $stateCounter'),
            Text('staticCounter: ${Probe.staticCounter}'),
            Text('globalCounter: $globalCounter'),
            Text('initStamp: $initStamp'),
            Text('startedAt: $startedAt'),
            const Text('LABEL v1'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _tap,
              child: const Text('Tap'),
            ),
          ],
        ),
      ),
    );
  }
}