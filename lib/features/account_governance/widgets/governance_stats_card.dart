import 'package:flutter/material.dart';

import 'governance_stat_cell.dart';

class GovernanceStatsCard extends StatelessWidget {
  const GovernanceStatsCard({
    super.key,
    required this.totalCount,
    required this.activeCount,
    required this.blockedCount,
    required this.archivedCount,
  });

  final int totalCount;
  final int activeCount;
  final int blockedCount;
  final int archivedCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            GovernanceStatCell(
              title: 'Total',
              value: '$totalCount',
              icon: Icons.people,
              color: Colors.indigo,
            ),
            GovernanceStatCell(
              title: 'Active',
              value: '$activeCount',
              icon: Icons.check_circle,
              color: Colors.green,
            ),
            GovernanceStatCell(
              title: 'Blocked',
              value: '$blockedCount',
              icon: Icons.block,
              color: Colors.red,
            ),
            GovernanceStatCell(
              title: 'Archived',
              value: '$archivedCount',
              icon: Icons.archive,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
