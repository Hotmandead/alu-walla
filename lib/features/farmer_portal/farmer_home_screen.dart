import 'package:alu_walla/core/models/farm.dart';
import 'package:alu_walla/core/repositories/farm_repository.dart';
import 'package:alu_walla/core/session/app_session.dart';
import 'package:alu_walla/features/auth/role_home.dart';
import 'package:alu_walla/features/farmer_portal/widgets/add_farm_dialog.dart';
import 'package:alu_walla/features/farmer_portal/widgets/farmer_farm_tile.dart';
import 'package:alu_walla/main.dart';
import 'package:flutter/material.dart';

class FarmerHomeScreen extends StatefulWidget {
  const FarmerHomeScreen({super.key});

  @override
  State<FarmerHomeScreen> createState() => _FarmerHomeScreenState();
}

class _FarmerHomeScreenState extends State<FarmerHomeScreen> {
  late final FarmRepository _farmRepo;
  List<Farm> _farms = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _farmRepo = FarmRepository(isar);
    _loadFarms();
  }

  Future<void> _loadFarms() async {
    final farmerId = AppSession.currentUser?.id;
    if (farmerId == null) {
      setState(() {
        _farms = [];
        _isLoading = false;
      });
      return;
    }

    setState(() => _isLoading = true);
    final farms = await _farmRepo.getFarmsByFarmer(farmerId);
    if (!mounted) return;
    setState(() {
      _farms = farms;
      _isLoading = false;
    });
  }

  void _showAddFarmDialog() {
    final farmer = AppSession.currentUser;
    if (farmer == null) return;

    showDialog<void>(
      context: context,
      builder: (context) => AddFarmDialog(
        onSubmit: ({
          required String name,
          required String? location,
          required List<CropType> crops,
        }) async {
          await _farmRepo.submitFarmByFarmer(
            farmerId: farmer.id,
            name: name,
            location: location,
            crops: crops,
          );
          await _loadFarms();
          if (!mounted) return;
          ScaffoldMessenger.of(this.context).showSnackBar(
            const SnackBar(
              content: Text('Farm submitted — waiting for admin approval.'),
            ),
          );
        },
      ),
    );
  }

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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddFarmDialog,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add farm'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                const SizedBox(height: 4),
                Text(
                  'Your farms appear below. New ones stay pending until admin approval.',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _farms.isEmpty
                    ? const Center(
                        child: Text('No farms yet. Tap Add farm to submit one.'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 88),
                        itemCount: _farms.length,
                        itemBuilder: (context, index) {
                          return FarmerFarmTile(farm: _farms[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
