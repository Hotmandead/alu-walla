import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:alu_walla/features/admin_dashboard/admin_dashboard_screen.dart';
import 'package:alu_walla/features/auth/login_screen.dart';
import 'package:alu_walla/features/farmer_portal/farmer_home_screen.dart';
import 'package:alu_walla/features/farmer_portal/farmer_pending_screen.dart';
import 'package:flutter/material.dart';

/// Picks the right home screen from [AppSession.currentUser].
class RoleHome extends StatelessWidget {
  const RoleHome({super.key});

  static void go(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RoleHome()),
      (_) => false,
    );
  }

  static void logout(BuildContext context) {
    AppSession.clear();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AppSession.currentUser;
    if (user == null) return const LoginScreen();

    if (user.status == UserStatus.blocked ||
        user.status == UserStatus.archived) {
      return _BlockedScreen(
        name: user.name,
        archived: user.status == UserStatus.archived,
      );
    }

    switch (user.role) {
      case UserRole.admin:
        return const AdminDashboardScreen();
      case UserRole.farmer:
        if (user.status == UserStatus.pending) {
          return const FarmerPendingScreen();
        }
        return const FarmerHomeScreen();
      case UserRole.distributor:
      case UserRole.stall:
        return _ComingSoonScreen(role: user.role);
    }
  }
}

class _BlockedScreen extends StatelessWidget {
  const _BlockedScreen({required this.name, this.archived = false});

  final String name;
  final bool archived;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                archived ? Icons.archive : Icons.block,
                size: 48,
                color: archived ? Colors.grey : Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                archived
                    ? 'Hi $name, your account has been archived.'
                    : 'Hi $name, your account is blocked.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => RoleHome.logout(context),
                child: const Text('Back to login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComingSoonScreen extends StatelessWidget {
  const _ComingSoonScreen({required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${role.name} home'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => RoleHome.logout(context),
          ),
        ],
      ),
      body: Center(
        child: Text('${role.name} portal is coming soon.'),
      ),
    );
  }
}
