import 'package:flutter/material.dart';

class CentralDistributionScreen extends StatelessWidget {
  const CentralDistributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Distribution Center'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            _InfoCard(
              title: 'Inbound Processing',
              subtitle:
                  'Receive, grade, and classify inventory from procurement.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Dispatch Planning',
              subtitle: 'Allocate stock to stalls and manage route readiness.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Inventory Control',
              subtitle:
                  'Track stock movement, losses, and replenishment needs.',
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
        leading: const Icon(Icons.local_shipping, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
