import 'package:alu_walla/core/session/app_session.dart';
import 'package:alu_walla/features/auth/role_home.dart';
import 'package:flutter/material.dart';

/// Shown when a farmer has signed up but admin has not activated them yet.
class FarmerPendingScreen extends StatelessWidget {
  const FarmerPendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name = AppSession.currentUser?.name ?? 'Farmer';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Awaiting verification'),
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.hourglass_top, size: 56, color: Colors.deepOrange.shade300),
              const SizedBox(height: 16),
              Text(
                'Thanks, $name',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your farmer account is pending admin verification. '
                'Once approved, log in again to open your farm portal.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
