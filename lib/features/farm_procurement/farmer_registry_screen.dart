import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/farm_repository.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:alu_walla/main.dart';
import 'package:flutter/material.dart';

/// Admin review queue: verify pending farmers, activate / deactivate.
/// Farmers sign up themselves — no "Add Farmer" here.
class FarmerRegistryScreen extends StatefulWidget {
  const FarmerRegistryScreen({super.key});

  @override
  State<FarmerRegistryScreen> createState() => _FarmerRegistryScreenState();
}

class _FarmerRegistryScreenState extends State<FarmerRegistryScreen> {
  late final FarmRepository _farmRepo;
  late final UserRepository _userRepo;
  List<UserAccount> _farmers = [];
  bool _isLoading = true;

  String get _actorName => AppSession.currentUser?.name ?? 'Unknown';

  @override
  void initState() {
    super.initState();
    _farmRepo = FarmRepository(isar);
    _userRepo = UserRepository(isar);
    _loadFarmers();
  }

  Future<void> _loadFarmers() async {
    setState(() => _isLoading = true);
    final farmers = await _farmRepo.getAllFarmers();
    // Pending first so verification is easy to spot.
    farmers.sort((a, b) {
      final rank = _statusRank(a.status).compareTo(_statusRank(b.status));
      if (rank != 0) return rank;
      return a.name.compareTo(b.name);
    });
    if (!mounted) return;
    setState(() {
      _farmers = farmers;
      _isLoading = false;
    });
  }

  int _statusRank(UserStatus status) {
    return switch (status) {
      UserStatus.pending => 0,
      UserStatus.active => 1,
      UserStatus.blocked => 2,
    };
  }

  Future<void> _activate(UserAccount farmer) async {
    try {
      await _userRepo.activateFarmer(
        farmerId: farmer.id,
        actorPerformingAction: _actorName,
      );
      if (!mounted) return;
      _showMessage('${farmer.name} is now active.');
      await _loadFarmers();
    } on ArgumentError catch (e) {
      if (!mounted) return;
      _showMessage(e.message ?? 'Could not activate farmer.', isError: true);
    }
  }

  Future<void> _deactivate(UserAccount farmer) async {
    try {
      await _userRepo.deactivateFarmer(
        farmerId: farmer.id,
        actorPerformingAction: _actorName,
      );
      if (!mounted) return;
      _showMessage('${farmer.name} has been blocked.');
      await _loadFarmers();
    } on ArgumentError catch (e) {
      if (!mounted) return;
      _showMessage(e.message ?? 'Could not deactivate farmer.', isError: true);
    }
  }

  void _showMessage(String text, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: isError ? Colors.red : null,
      ),
    );
  }

  Color _statusColor(UserStatus status) {
    return switch (status) {
      UserStatus.pending => Colors.orange,
      UserStatus.active => Colors.green,
      UserStatus.blocked => Colors.red,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer verification'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey.shade100,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _farmers.isEmpty
              ? const Center(
                  child: Text('No farmer signups yet.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: _farmers.length,
                  itemBuilder: (context, index) {
                    final farmer = _farmers[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _statusColor(farmer.status)
                              .withValues(alpha: 0.15),
                          child: Icon(
                            Icons.agriculture,
                            color: _statusColor(farmer.status),
                          ),
                        ),
                        title: Text(farmer.name),
                        subtitle: Text(
                          '${farmer.phone} • ${farmer.status.name}',
                        ),
                        trailing: switch (farmer.status) {
                          UserStatus.pending => FilledButton(
                              onPressed: () => _activate(farmer),
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.teal,
                              ),
                              child: const Text('Activate'),
                            ),
                          UserStatus.active => TextButton(
                              onPressed: () => _deactivate(farmer),
                              child: const Text(
                                'Block',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          UserStatus.blocked => TextButton(
                              onPressed: () => _activate(farmer),
                              child: const Text('Restore'),
                            ),
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
