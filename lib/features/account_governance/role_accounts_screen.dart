import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/farm_repository.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:flutter/material.dart';

import '../../main.dart';
import 'widgets/archive_user_dialog.dart';
import 'widgets/phone_search_field.dart';
import 'widgets/user_account_tile.dart';

class RoleAccountsScreen extends StatefulWidget {
  const RoleAccountsScreen({super.key, required this.role});

  final UserRole role;

  @override
  State<RoleAccountsScreen> createState() => _RoleAccountsScreenState();
}

class _RoleAccountsScreenState extends State<RoleAccountsScreen> {
  late final UserRepository _userRepo;
  late final FarmRepository _farmRepo;
  final TextEditingController _searchCtrl = TextEditingController();
  List<UserAccount> _users = [];
  String _phoneQuery = '';
  bool _isLoading = true;

  String get _title => switch (widget.role) {
        UserRole.admin => 'Admins',
        UserRole.distributor => 'Distributors',
        UserRole.farmer => 'Farmers',
        UserRole.stall => 'Stall Staff',
      };

  List<UserAccount> get _filteredUsers {
    final base = _phoneQuery.isEmpty
        ? _users
        : _users.where((u) => u.phone.contains(_phoneQuery)).toList();

    final activeish =
        base.where((u) => u.status != UserStatus.archived).toList();
    final archived =
        base.where((u) => u.status == UserStatus.archived).toList();
    return [...activeish, ...archived];
  }

  @override
  void initState() {
    super.initState();
    _userRepo = UserRepository(isar);
    _farmRepo = FarmRepository(isar);
    _loadUsers();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    final all = await _userRepo.getAllUsers();
    if (!mounted) return;
    setState(() {
      _users = all.where((u) => u.role == widget.role).toList();
      _isLoading = false;
    });
  }

  Future<void> _toggleStatus(UserAccount user) async {
    if (user.status == UserStatus.archived) return;

    try {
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
    } on ArgumentError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Could not update status.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showArchiveDialog(UserAccount user) async {
    var farmCount = 0;
    if (user.role == UserRole.farmer) {
      final farms = await _farmRepo.getFarmsByFarmer(user.id);
      farmCount = farms.length;
    }
    if (!mounted) return;

    final archived = await showDialog<bool>(
      context: context,
      builder: (context) => ArchiveUserDialog(
        user: user,
        userRepo: _userRepo,
        farmCount: farmCount,
      ),
    );

    if (archived != true || !mounted) return;
    await _loadUsers();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${user.name} has been archived.'),
        backgroundColor: Colors.orange.shade800,
      ),
    );
  }

  Future<void> _showRestoreDialog(UserAccount user) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restore user?'),
        content: Text(
          'Restore ${user.name} to active status?\n\n'
          'Farms stay deactivated — re-enable them from the farm registry if needed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Restore'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await _userRepo.restoreArchivedUser(
        userId: user.id,
        actorPerformingAction: AppSession.currentUser?.name ?? 'Unknown',
      );
      await _loadUsers();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${user.name} has been restored.'),
          backgroundColor: Colors.green,
        ),
      );
    } on ArgumentError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Could not restore user.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredUsers;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: ColoredBox(
        color: Colors.grey.shade100,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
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
                    child: _users.isEmpty
                        ? Center(child: Text('No $_title found.'))
                        : filtered.isEmpty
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
                                    onArchive: _showArchiveDialog,
                                    onRestore: _showRestoreDialog,
                                  );
                                },
                              ),
                  ),
                ],
              ),
      ),
    );
  }
}
