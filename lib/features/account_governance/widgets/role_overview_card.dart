import 'package:alu_walla/core/models/user_account.dart';
import 'package:flutter/material.dart';

class RoleOverviewCard extends StatelessWidget {
  const RoleOverviewCard({
    super.key,
    required this.role,
    required this.totalCount,
    required this.activeCount,
    required this.blockedCount,
    required this.archivedCount,
    required this.onTap,
  });

  final UserRole role;
  final int totalCount;
  final int activeCount;
  final int blockedCount;
  final int archivedCount;
  final VoidCallback onTap;

  IconData get _icon => switch (role) {
    UserRole.admin => Icons.shield,
    UserRole.distributor => Icons.local_shipping,
    UserRole.farmer => Icons.agriculture,
    UserRole.stall => Icons.storefront,
  };

  Color get _color => switch (role) {
    UserRole.admin => Colors.indigo,
    UserRole.distributor => Colors.blue,
    UserRole.farmer => Colors.teal,
    UserRole.stall => Colors.orange,
  };

  String get _title => switch (role) {
    UserRole.admin => 'Admins',
    UserRole.distributor => 'Distributors',
    UserRole.farmer => 'Farmers',
    UserRole.stall => 'Stall Staff',
  };

  @override
  Widget build(BuildContext context) {
    final color = _color;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: color.withOpacity(0.12),
                    child: Icon(_icon, color: color, size: 22),
                  ),
                  const Spacer(),
                  Icon(Icons.chevron_right, color: Colors.grey.shade400),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                _title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$totalCount account${totalCount == 1 ? '' : 's'}',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
              ),
              const Spacer(),
              Row(
                children: [
                  _MiniStat(
                    label: 'Active',
                    value: activeCount,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 10),
                  _MiniStat(
                    label: 'Blocked',
                    value: blockedCount,
                    color: Colors.red,
                  ),
                  const SizedBox(width: 10),
                  _MiniStat(
                    label: 'Archived',
                    value: archivedCount,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$value',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 13,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
