import 'package:flutter/material.dart';

import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/features/demand/demand_list_screen.dart';
import 'package:alu_walla/features/inventory/inventory_screen.dart';
import 'package:alu_walla/main.dart' show isar;

/// Provider role shell after J0 — entry to inventory / demand.
class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({
    super.key,
    required this.profile,
    required this.onSignOut,
  });

  final UserProfile profile;
  final VoidCallback onSignOut;

  void _openInventory(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InventoryScreen(
          isar: isar,
          providerRemoteId: profile.remoteId,
        ),
      ),
    );
  }

  void _openDemand(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DemandListScreen(isar: isar),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = profile.displayName ?? profile.email ?? 'Provider';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider'),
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
          Text('Welcome, $name', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Manage stock and pending stall demand.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: const Text('Inventory'),
            subtitle: const Text('kg + quality presets'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openInventory(context),
          ),
          ListTile(
            leading: const Icon(Icons.list_alt_outlined),
            title: const Text('Demand list'),
            subtitle: const Text('Pending stall orders'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openDemand(context),
          ),
        ],
      ),
    );
  }
}
