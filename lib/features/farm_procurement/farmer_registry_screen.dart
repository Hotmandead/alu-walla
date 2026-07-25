import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../main.dart';
import '../../core/models/user_account.dart';
import '../../core/repositories/farm_repository.dart';

class FarmerRegistryScreen extends StatefulWidget {
  const FarmerRegistryScreen({super.key});

  @override
  State<FarmerRegistryScreen> createState() => _FarmerRegistryScreenState();
}

class _FarmerRegistryScreenState extends State<FarmerRegistryScreen> {
  late final FarmRepository _farmRepo;
  List<UserAccount> _farmers = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _farmRepo = FarmRepository(isar);
    _loadFarmers();
  }

  Future<void> _loadFarmers() async {
    setState(() => _isLoading = true);
    final farmers = await _farmRepo.getAllFarmers();
    setState(() {
      _farmers = farmers;
      _isLoading = false;
    });
  }

  void _showAddFarmerDialog() {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Register Farmer'),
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
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                _showMessage('Please fill in all fields.', isError: true);
                return;
              }
              if (phone.length < 11) {
                _showMessage('Enter a valid 11-digit phone number.');
                return;
              }

              try {
                await _farmRepo.addFarmer(
                  name: name,
                  phone: phone,
                  adminPerformingAction: 'SuperAdmin',
                );

                if (context.mounted) Navigator.pop(context);
                _loadFarmers();
              } on ArgumentError catch (e) {
                _showMessage(e.message ?? 'Could not register farmer.',
                    isError: true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showMessage(String text, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: isError ? Colors.red : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Registry'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _farmers.isEmpty
          ? const Center(child: Text('No farmers registered yet.'))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _farmers.length,
              itemBuilder: (context, index) {
                final farmer = _farmers[index];
                final isActive = farmer.status == UserStatus.active;

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal.shade100,
                      child: Icon(
                        Icons.agriculture,
                        color: isActive ? Colors.teal : Colors.grey,
                      ),
                    ),
                    title: Text(
                      farmer.name,
                      style: TextStyle(
                        color: isActive ? Colors.black : Colors.grey,
                      ),
                    ),
                    subtitle: Text('${farmer.phone} • ${farmer.status.name}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddFarmerDialog,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Farmer'),
      ),
    );
  }
}
