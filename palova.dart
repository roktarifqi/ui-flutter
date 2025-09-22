import 'package:flutter/material.dart';

class PavlovaPage extends StatelessWidget {
  const PavlovaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Strawberry Pavlova')),
      body: Center(
        child: Column(
          children: [
            const Text(
              'Strawberry Pavlova',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. '
                'Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.',
                textAlign: TextAlign.center,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star, color: Colors.red),
                Icon(Icons.star, color: Colors.red),
                Icon(Icons.star, color: Colors.red),
                Icon(Icons.star, color: Colors.red),
                Icon(Icons.star, color: Colors.grey),
                SizedBox(width: 8),
                Text('170 Reviews'),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _InfoColumn(icon: Icons.kitchen, label: 'PREP:', value: '25 min'),
                _InfoColumn(icon: Icons.timer, label: 'COOK:', value: '1 hr'),
                _InfoColumn(icon: Icons.restaurant, label: 'FEEDS:', value: '4-6'),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoColumn({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }
}
