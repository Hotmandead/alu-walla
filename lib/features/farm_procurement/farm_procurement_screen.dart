import 'package:flutter/material.dart';

class FarmProcurementScreen extends StatelessWidget {
  const FarmProcurementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Procurement'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            _InfoCard(
              title: 'Procurement Intake',
              subtitle:
                  'Capture harvests from farms and assign quality batches.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Farmer Registry',
              subtitle: 'Track farmer profiles, contracts, and payment status.',
            ),
            SizedBox(height: 12),
            _InfoCard(
              title: 'Yield Reporting',
              subtitle:
                  'Monitor collection volumes and procurement performance.',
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
        leading: const Icon(Icons.agriculture, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
