import 'package:alu_walla/core/session/app_session.dart';
import 'package:alu_walla/features/auth/role_home.dart';
import 'package:flutter/material.dart';

/// Minimal farmer home shell — farms/crops/yields come in the next steps.
class FarmerHomeScreen extends StatelessWidget {
  const FarmerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppSession.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer portal'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () => RoleHome.logout(context),
          ),
        ],
      ),
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${user?.name ?? 'Farmer'}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Phone: ${user?.phone ?? '—'}',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 24),
            const Card(
              child: ListTile(
                leading: Icon(Icons.agriculture, color: Colors.deepOrange),
                title: Text('Your farms'),
                subtitle: Text('Add farms and crops — coming next.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
