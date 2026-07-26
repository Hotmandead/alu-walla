import 'package:flutter/material.dart';
import 'admin_kpi_card.dart';

class AdminOverviewSection extends StatelessWidget {
  const AdminOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'System Overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 6),
        Row(
          children: [
            AdminKpiCard(
              title: 'Active Stalls',
              value: '100',
              icon: Icons.storefront,
              color: Colors.green,
            ),
            SizedBox(width: 8),
            AdminKpiCard(
              title: 'System Yield',
              value: '78.4%',
              icon: Icons.pie_chart,
              color: Colors.blue,
            ),
          ],
        ),
      ],
    );
  }
}
