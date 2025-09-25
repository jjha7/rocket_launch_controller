import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});
  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  bool _celebrated = false;

  void _update(int value) {
    setState(() {
      final before = _counter;
      _counter = value.clamp(0, 100);
      if (_counter == 100 && (!_celebrated || before != 100)) {
        _celebrated = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('LIFTOFF!'),
              content: const Text('Congratulations, mission accomplished.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        });
      } else if (_counter < 100) {
        _celebrated = false;
      }
    });
  }

  Color get _statusColor {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: _statusColor,
              ),
            ),
            if (_counter == 100)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('LIFTOFF!', style: TextStyle(fontSize: 24)),
              ),
            Slider(
              min: 0,
              max: 100,
              divisions: 100,
              value: _counter.toDouble(),
              onChanged: (v) => _update(v.round()),
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: _counter < 100 ? () => _update(_counter + 1) : null,
                  icon: const Icon(Icons.local_fire_department),
                  label: const Text('Ignite +1'),
                ),
                ElevatedButton.icon(
                  onPressed: _counter > 0 ? () => _update(_counter - 1) : null,
                  icon: const Icon(Icons.arrow_downward),
                  label: const Text('Decrement -1'),
                ),
                OutlinedButton.icon(
                  onPressed: _counter != 0 ? () => _update(0) : null,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
