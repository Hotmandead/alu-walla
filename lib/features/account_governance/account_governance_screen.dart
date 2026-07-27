import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:flutter/material.dart';

import '../../main.dart';
import 'widgets/add_staff_dialog.dart';
import 'widgets/governance_stats_card.dart';
import 'widgets/phone_search_field.dart';
import 'widgets/user_account_tile.dart';

class AccountGovernanceScreen extends StatefulWidget {
  const AccountGovernanceScreen({super.key});

  @override
  State<AccountGovernanceScreen> createState() =>
      _AccountGovernanceScreenState();
}

class _AccountGovernanceScreenState extends State<AccountGovernanceScreen> {
  late final UserRepository _userRepo;
  final TextEditingController _searchCtrl = TextEditingController();
  List<UserAccount> _users = [];
  String _phoneQuery = '';
  bool _isLoading = true;

  List<UserAccount> get _filteredUsers {
    if (_phoneQuery.isEmpty) return _users;
    return _users.where((u) => u.phone.contains(_phoneQuery)).toList();
  }

  int get _activeCount =>
      _users.where((u) => u.status == UserStatus.active).length;

  int get _blockedCount =>
      _users.where((u) => u.status == UserStatus.blocked).length;

  @override
  void initState() {
    super.initState();
    _userRepo = UserRepository(isar);
    _loadUsers();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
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

  Future<void> _toggleStatus(UserAccount user) async {
    await _userRepo.toggleUserStatus(
      user.id,
      AppSession.currentUser?.name ?? 'Unknown',
    );
    await _loadUsers();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${user.name} has been ${user.status == UserStatus.active ? "blocked" : "restored"}.',
        ),
        backgroundColor:
            user.status == UserStatus.active ? Colors.red : Colors.green,
      ),
    );
  }

  void _showAddUserDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => AddStaffDialog(
        userRepo: _userRepo,
        onSaved: _loadUsers,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredUsers;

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
            : _users.isEmpty
                ? const Center(child: Text('No staff accounts found.'))
                : Column(
                    children: [
                      GovernanceStatsCard(
                        totalCount: _users.length,
                        activeCount: _activeCount,
                        blockedCount: _blockedCount,
                      ),
                      PhoneSearchField(
                        controller: _searchCtrl,
                        query: _phoneQuery,
                        onChanged: (value) =>
                            setState(() => _phoneQuery = value),
                        onClear: () {
                          _searchCtrl.clear();
                          setState(() => _phoneQuery = '');
                        },
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: filtered.isEmpty
                            ? const Center(
                                child: Text(
                                  'No users match that phone number.',
                                ),
                              )
                            : ListView.builder(
                                itemCount: filtered.length,
                                itemBuilder: (context, index) {
                                  return UserAccountTile(
                                    user: filtered[index],
                                    onToggleStatus: _toggleStatus,
                                  );
                                },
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
