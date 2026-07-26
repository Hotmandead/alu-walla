import 'package:flutter/material.dart';

import 'farmer_registry_screen.dart';
import 'farm_registry_screen.dart';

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
          children: [
            _ModuleCard(
              title: 'Farmer verification',
              subtitle:
                  'Review signups. Activate pending farmers or block active ones.',
              icon: Icons.person_outline,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FarmerRegistryScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            _ModuleCard(
              title: 'Farm Registry',
              subtitle:
                  'Link farms to farmers. Each farm can grow multiple crops.',
              icon: Icons.landscape,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FarmRegistryScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            const _ModuleCard(
              title: 'Procurement Intake',
              subtitle:
                  'Capture harvests from farms and assign quality batches.',
              icon: Icons.inventory_2_outlined,
              enabled: false,
            ),
            const SizedBox(height: 12),
            const _ModuleCard(
              title: 'Yield Reporting',
              subtitle:
                  'Monitor collection volumes and procurement performance.',
              icon: Icons.bar_chart,
              enabled: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
    this.enabled = true,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        enabled: enabled,
        leading: Icon(icon, color: enabled ? Colors.teal : Colors.grey),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: enabled ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: enabled
            ? const Icon(Icons.chevron_right)
            : Chip(
                label: const Text('Soon', style: TextStyle(fontSize: 11)),
                visualDensity: VisualDensity.compact,
              ),
        onTap: enabled ? onTap : null,
      ),
    );
  }
}
