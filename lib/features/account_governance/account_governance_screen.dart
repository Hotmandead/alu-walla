import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../main.dart';
import 'package:alu_walla/core/models/user_account.dart';
import 'package:alu_walla/core/repositories/user_repository.dart';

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

  @override
  void initState() {
    super.initState();
    _userRepo = UserRepository(isar);
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    final users = await _userRepo.getAllUsers();
    setState(() {
      _users = users;
      _isLoading = false;
    });
  }

  Future<void> _toggleStatus(UserAccount user) async {
    // In a real app, 'SuperAdmin' would be pulled from the currently logged-in user's session
    await _userRepo.toggleUserStatus(user.id, 'SuperAdmin');
    await _loadUsers(); // Refresh the list

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${user.name} has been ${user.status == UserStatus.active ? "blocked" : "restored"}.',
          ),
          backgroundColor: user.status == UserStatus.active
              ? Colors.red
              : Colors.green,
        ),
      );
    }
  }

  // Quick dialog to add a mock user for testing
  void _showAddUserDialog() {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    UserRole selectedRole = UserRole.stall;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Onboard New Staff'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone Number'),
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter
                    .digitsOnly, // Blocks pasted characters
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<UserRole>(
              initialValue: selectedRole,
              items: UserRole.values.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (val) => selectedRole = val!,
              decoration: const InputDecoration(labelText: 'Assign Role'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              final phone = phoneCtrl.text.trim();

              if (name.isEmpty || phone.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please fill in all fields.'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // 2. Enforce minimum length for standard phone numbers (11 digits)
              if (phone.length < 11) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Please enter a valid 11-digit phone number.',
                    ),
                  ),
                );
                return; // Stop execution
              }

              try {
                await _userRepo.addUser(
                  name: name,
                  phone: phone,
                  role: selectedRole,
                  adminPerformingAction: 'SuperAdmin',
                );

                if (context.mounted) Navigator.pop(context);
                _loadUsers();
              } on ArgumentError catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(e.message ?? 'Could not save user.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('Save User'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Governance'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _users.isEmpty
          ? const Center(child: Text('No staff accounts found.'))
          : ListView.builder(
              itemCount: _users.length,
              itemBuilder: (context, index) {
                final user = _users[index];
                final isActive = user.status == UserStatus.active;

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isActive
                          ? Colors.indigo.shade100
                          : Colors.red.shade100,
                      child: Icon(
                        switch (user.role) {
                          UserRole.admin => Icons.shield,
                          UserRole.distributor => Icons.local_shipping,
                          UserRole.farmer => Icons.agriculture,
                          UserRole.stall => Icons.storefront,
                        },
                        color: isActive ? Colors.indigo : Colors.red,
                      ),
                    ),
                    title: Text(
                      user.name,
                      style: TextStyle(
                        decoration: isActive
                            ? TextDecoration.none
                            : TextDecoration.lineThrough,
                        color: isActive ? Colors.black : Colors.grey,
                      ),
                    ),
                    subtitle: Text(
                      '${user.role.name.toUpperCase()} • ${user.phone}',
                    ),
                    trailing: Switch(
                      value: isActive,
                      activeColor: Colors.green,
                      inactiveThumbColor: Colors.red,
                      onChanged: (_) => _toggleStatus(user),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddUserDialog,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Staff'),
      ),
    );
  }
}
