// Passport Kiosk Self-Service Check (Flutter, style B). Status flows through a stream; the UI rebuilds with StreamBuilder.
import 'package:flutter/material.dart';
import 'checker.dart';

void main() => runApp(const CheckApp());

class CheckApp extends StatefulWidget {
  const CheckApp({super.key});

  @override
  State<CheckApp> createState() => _CheckAppState();
}

class _CheckAppState extends State<CheckApp> {
  final _checker = Checker(useCase: 'kiosk-passport');

  @override
  void initState() {
    super.initState();
    _checker.activate();
  }

  @override
  void dispose() {
    _checker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Passport Kiosk Self-Service Check',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Passport Kiosk Self-Service Check')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StreamBuilder<String>(
                stream: _checker.statuses,
                initialData: 'Starting...',
                builder: (context, snapshot) => Text(snapshot.data ?? '', textAlign: TextAlign.center),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => _checker.run('/path/to/probe.jpg'),
                child: const Text('Start check'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
