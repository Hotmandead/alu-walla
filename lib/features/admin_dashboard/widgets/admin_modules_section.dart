import 'package:alu_walla/features/account_governance/account_governance_screen.dart';
import 'package:alu_walla/features/central_distribution/central_distribution_screen.dart';
import 'package:alu_walla/features/farm_procurement/farm_procurement_screen.dart';
import 'package:alu_walla/features/stall_pos/stall_pos_screen.dart';
import 'package:flutter/material.dart';
import '../action_logs_screen.dart';
import 'admin_module_card.dart';

class AdminModulesSection extends StatelessWidget {
  const AdminModulesSection({super.key});

  void _push(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void _showPending(BuildContext context, String moduleName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$moduleName is pending development.')),
    );
  }

  List<_ModuleSpec> _modules(BuildContext context) {
    return [
      _ModuleSpec(
        'Account Governance',
        Icons.manage_accounts,
        Colors.indigo,
        () => _push(context, const AccountGovernanceScreen()),
      ),
      _ModuleSpec(
        'Farm Procurement',
        Icons.agriculture,
        Colors.teal,
        () => _push(context, const FarmProcurementScreen()),
      ),
      _ModuleSpec(
        'Distribution Center',
        Icons.local_shipping,
        Colors.blue,
        () => _push(context, const CentralDistributionScreen()),
      ),
      _ModuleSpec(
        'Stall POS',
        Icons.storefront,
        Colors.orange,
        () => _push(context, const StallPosScreen()),
      ),
      _ModuleSpec(
        'System Audit Logs',
        Icons.list_alt,
        Colors.orange.shade700,
        () => _push(context, const ActionLogsScreen()),
      ),
      _ModuleSpec(
        'Master Override',
        Icons.edit_note,
        Colors.red.shade700,
        () => _showPending(context, 'Master Override Module'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Management Modules',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Operational Tiers',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(child: _ModulesGrid(modules: _modules(context))),
      ],
    );
  }
}

class _ModuleSpec {
  const _ModuleSpec(this.title, this.icon, this.color, this.onTap);

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}

class _ModulesGrid extends StatelessWidget {
  const _ModulesGrid({required this.modules});

  final List<_ModuleSpec> modules;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const crossAxisCount = 2;
        const rowCount = 3;
        const spacing = 8.0;
        final itemHeight =
            (constraints.maxHeight - spacing * (rowCount - 1)) / rowCount;
        final itemWidth =
            (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
            crossAxisCount;

        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: itemWidth / itemHeight,
          children: [
            for (final m in modules)
              AdminModuleCard(
                title: m.title,
                icon: m.icon,
                color: m.color,
                onTap: m.onTap,
              ),
          ],
        );
      },
    );
  }
}
