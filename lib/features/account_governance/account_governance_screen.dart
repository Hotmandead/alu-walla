import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';
import 'package:flutter/material.dart';

import '../../main.dart';
import 'role_accounts_screen.dart';
import 'widgets/add_staff_dialog.dart';
import 'widgets/governance_stats_card.dart';
import 'widgets/role_overview_card.dart';

class AccountGovernanceScreen extends StatefulWidget {
  const AccountGovernanceScreen({super.key});

  @override
  State<AccountGovernanceScreen> createState() =>
      _AccountGovernanceScreenState();
}

class _AccountGovernanceScreenState extends State<AccountGovernanceScreen> {
  late final UserRepository _userRepo;
  List<UserAccount> _users = [];
  bool _isLoading = true;

  int get _activeCount =>
      _users.where((u) => u.status == UserStatus.active).length;

  int get _blockedCount =>
      _users.where((u) => u.status == UserStatus.blocked).length;

  int get _archivedCount =>
      _users.where((u) => u.status == UserStatus.archived).length;

  @override
  void initState() {
    super.initState();
    _userRepo = UserRepository(isar);
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    final users = await _userRepo.getAllUsers();
    if (!mounted) return;
    setState(() {
      _users = users;
      _isLoading = false;
    });
  }

  List<UserAccount> _usersFor(UserRole role) =>
      _users.where((u) => u.role == role).toList();

  int _countStatus(UserRole role, UserStatus status) =>
      _usersFor(role).where((u) => u.status == status).length;

  Future<void> _openRole(UserRole role) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => RoleAccountsScreen(role: role)),
    );
    if (!mounted) return;
    await _loadUsers();
  }

  void _showAddUserDialog() {
    showDialog<void>(
      context: context,
      builder: (context) =>
          AddStaffDialog(userRepo: _userRepo, onSaved: _loadUsers),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Governance'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: ColoredBox(
        color: Colors.grey.shade100,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  GovernanceStatsCard(
                    totalCount: _users.length,
                    activeCount: _activeCount,
                    blockedCount: _blockedCount,
                    archivedCount: _archivedCount,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 88),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          const crossAxisCount = 2;
                          const rowCount = 2;
                          const spacing = 8.0;
                          final itemHeight =
                              (constraints.maxHeight -
                                  spacing * (rowCount - 1)) /
                              rowCount;
                          final itemWidth =
                              (constraints.maxWidth -
                                  spacing * (crossAxisCount - 1)) /
                              crossAxisCount;

                          return GridView.count(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: spacing,
                            mainAxisSpacing: spacing,
                            physics: const NeverScrollableScrollPhysics(),
                            childAspectRatio: itemWidth / itemHeight,
                            children: [
                              for (final role in UserRole.values)
                                RoleOverviewCard(
                                  role: role,
                                  totalCount: _usersFor(role).length,
                                  activeCount: _countStatus(
                                    role,
                                    UserStatus.active,
                                  ),
                                  blockedCount: _countStatus(
                                    role,
                                    UserStatus.blocked,
                                  ),
                                  archivedCount: _countStatus(
                                    role,
                                    UserStatus.archived,
                                  ),
                                  onTap: () => _openRole(role),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddUserDialog,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Staff'),
      ),
    );
  }
}
