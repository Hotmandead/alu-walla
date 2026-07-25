import 'package:alu_walla/features/account_governance/account_governance_screen.dart';
import 'package:alu_walla/features/central_distribution/central_distribution_screen.dart';
import 'package:alu_walla/features/farm_procurement/farm_procurement_screen.dart';
import 'package:alu_walla/features/stall_pos/stall_pos_screen.dart';
import 'package:flutter/material.dart';
import 'action_logs_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Admin Command Center',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'System Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            // Top KPI Summary Cards (Placeholder data for now)
            Row(
              children: [
                _buildKpiCard(
                  'Active Stalls',
                  '100',
                  Icons.storefront,
                  Colors.green,
                ),
                const SizedBox(width: 12),
                _buildKpiCard(
                  'System Yield',
                  '78.4%',
                  Icons.pie_chart,
                  Colors.blue,
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              'Management Modules',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Operational Tiers',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 12),

            // Grid of Admin Features based on SRS Requirements
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildModuleCard(
                    context,
                    title: 'Account Governance',
                    icon: Icons.manage_accounts,
                    color: Colors.indigo,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AccountGovernanceScreen(),
                        ),
                      );
                    },
                  ),
                  _buildModuleCard(
                    context,
                    title: 'Farm Procurement',
                    icon: Icons.agriculture,
                    color: Colors.teal,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FarmProcurementScreen(),
                        ),
                      );
                    },
                  ),
                  _buildModuleCard(
                    context,
                    title: 'Distribution Center',
                    icon: Icons.local_shipping,
                    color: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const CentralDistributionScreen(),
                        ),
                      );
                    },
                  ),
                  _buildModuleCard(
                    context,
                    title: 'Stall POS',
                    icon: Icons.storefront,
                    color: Colors.orange,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const StallPosScreen(),
                        ),
                      );
                    },
                  ),
                  _buildModuleCard(
                    context,
                    title: 'System Audit Logs',
                    icon: Icons.list_alt,
                    color: Colors.orange.shade700,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ActionLogsScreen(),
                        ),
                      );
                    },
                  ),
                  _buildModuleCard(
                    context,
                    title: 'Master Override',
                    icon: Icons.edit_note,
                    color: Colors.red.shade700,
                    onTap: () {
                      // TODO: Navigate to Inventory Override Screen
                      _showPendingSnackBar(context, 'Master Override Module');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // UI Helper for the Top KPI Cards
  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // UI Helper for the Module Grid Buttons
  Widget _buildModuleCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  void _showPendingSnackBar(BuildContext context, String moduleName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$moduleName is pending development.')),
    );
  }
}
