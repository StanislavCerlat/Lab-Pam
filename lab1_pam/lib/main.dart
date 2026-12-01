import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consum combustibil',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _distantaController = TextEditingController();
  final _combustibilController = TextEditingController();
  String _rezultat = 'Introduceți datele și apăsați Calculează';

  void _calculeaza() {
    final distanta =
    double.tryParse(_distantaController.text.replaceAll(',', '.'));
    final combustibil =
    double.tryParse(_combustibilController.text.replaceAll(',', '.'));

    setState(() {
      if (distanta == null || combustibil == null) {
        _rezultat = 'Introduceți numere valide!';
      } else if (distanta <= 0) {
        _rezultat = 'Distanța trebuie să fie mai mare decât 0!';
      } else {
        final consum = combustibil / distanta * 100;
        _rezultat = 'Consum mediu: ${consum.toStringAsFixed(2)} l/100 km';
      }
    });
  }

  @override
  void dispose() {
    _distantaController.dispose();
    _combustibilController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator consum')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _distantaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Distanța parcursă (km)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _combustibilController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Combustibil consumat (litri)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculeaza,
              child: const Text('Calculează'),
            ),
            const SizedBox(height: 24),
            Text(_rezultat, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}