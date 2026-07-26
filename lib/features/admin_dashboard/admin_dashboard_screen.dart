import 'package:alu_walla/features/auth/role_home.dart';
import 'package:flutter/material.dart';
import 'widgets/admin_modules_section.dart';
import 'widgets/admin_overview_section.dart';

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
        actions: [
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () => RoleHome.logout(context),
          ),
        ],
      ),
      body: Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.all(16.0),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AdminOverviewSection(),
            SizedBox(height: 12),
            Expanded(child: AdminModulesSection()),
          ],
        ),
      ),
    );
  }
}
