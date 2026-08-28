import 'package:flutter/material.dart';

import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/features/orders/stall_orders_screen.dart';
import 'package:alu_walla/main.dart' show isar;

/// Stall role shell after J0 — entry to orders / prep.
class StallHomeScreen extends StatelessWidget {
  const StallHomeScreen({
    super.key,
    required this.profile,
    required this.onSignOut,
  });

  final UserProfile profile;
  final VoidCallback onSignOut;

  void _openOrders(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StallOrdersScreen(
          isar: isar,
          stallRemoteId: profile.remoteId,
        ),
      ),
    );
  }

  void _prepSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Prep & offers — later journey')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final code = profile.stallPseudonym;
    final title = code != null ? 'Stall #$code' : 'Stall';

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: onSignOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Welcome', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Place orders and prep when stock arrives.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.shopping_bag_outlined),
            title: const Text('Orders'),
            subtitle: const Text('Order, schedule, recurring, history'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openOrders(context),
          ),
          ListTile(
            leading: const Icon(Icons.soup_kitchen_outlined),
            title: const Text('Prep'),
            subtitle: const Text('Coming later (J6)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _prepSoon(context),
          ),
        ],
      ),
    );
  }
}
