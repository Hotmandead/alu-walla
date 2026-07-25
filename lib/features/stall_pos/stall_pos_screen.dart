import 'package:flutter/material.dart';

class StallPosScreen extends StatelessWidget {
  const StallPosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stall POS'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            _InfoCard(
              title: 'Sales Transactions',
              subtitle: 'Process sales quickly for street-level operations.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Replenishment',
              subtitle:
                  'Request and receive stock from the distribution center.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Daily Settlement',
              subtitle: 'Close the day with cash flow and inventory summaries.',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.storefront, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
