import 'package:flutter/material.dart';

import '../../main.dart';
import '../../core/models/farm.dart';
import '../../core/models/user_account.dart';
import '../../core/repositories/farm_repository.dart';
import '../../core/session/app_session.dart';

class FarmRegistryScreen extends StatefulWidget {
  const FarmRegistryScreen({super.key});

  @override
  State<FarmRegistryScreen> createState() => _FarmRegistryScreenState();
}

class _FarmRegistryScreenState extends State<FarmRegistryScreen> {
  late final FarmRepository _farmRepo;
  List<Farm> _farms = [];
  Map<int, UserAccount> _farmerLookup = {};
  bool _isLoading = true;

  String get _actorName => AppSession.currentUser?.name ?? 'Unknown';

  @override
  void initState() {
    super.initState();
    _farmRepo = FarmRepository(isar);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final farms = await _farmRepo.getAllFarms();
    final farmers = await _farmRepo.getAllFarmers();
    setState(() {
      _farms = farms;
      _farmerLookup = {for (final f in farmers) f.id: f};
      _isLoading = false;
    });
  }

  void _showAddFarmDialog() async {
    final farmers = await _farmRepo.getAllFarmers();
    if (farmers.isEmpty) {
      _showMessage('Register a farmer before adding a farm.');
      return;
    }

    if (!mounted) return;

    final nameCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    int selectedFarmerId = farmers.first.id;
    final selectedCrops = <CropType>{CropType.potato};

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Register Farm'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: selectedFarmerId,
                  decoration: const InputDecoration(labelText: 'Owner (Farmer)'),
                  items: farmers
                      .map(
                        (f) => DropdownMenuItem(
                          value: f.id,
                          child: Text(f.name),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedFarmerId = val);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Farm Name'),
                ),
                TextField(
                  controller: locationCtrl,
                  decoration: const InputDecoration(labelText: 'Location'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Crops grown (select one or more)',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: CropType.values.map((crop) {
                    final selected = selectedCrops.contains(crop);
                    return FilterChip(
                      label: Text(_cropLabel(crop)),
                      selected: selected,
                      onSelected: (isSelected) {
                        setDialogState(() {
                          if (isSelected) {
                            selectedCrops.add(crop);
                          } else {
                            selectedCrops.remove(crop);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  await _farmRepo.addFarm(
                    farmerId: selectedFarmerId,
                    name: nameCtrl.text,
                    location: locationCtrl.text,
                    crops: selectedCrops.toList(),
                    actorPerformingAction: _actorName,
                  );
                  if (mounted) Navigator.pop(context);
                  _loadData();
                } on ArgumentError catch (e) {
                  _showMessage(e.message);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  String _cropLabel(CropType crop) {
    return crop.name[0].toUpperCase() + crop.name.substring(1);
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Registry'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _farms.isEmpty
          ? const Center(child: Text('No farms registered yet.'))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _farms.length,
              itemBuilder: (context, index) {
                final farm = _farms[index];
                final farmer = _farmerLookup[farm.farmerId];
                final crops = farm.crops.map(_cropLabel).join(', ');

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: farm.isActive
                          ? Colors.green.shade100
                          : Colors.grey.shade300,
                      child: Icon(
                        Icons.landscape,
                        color: farm.isActive ? Colors.green : Colors.grey,
                      ),
                    ),
                    title: Text(farm.name),
                    subtitle: Text(
                      'Owner: ${farmer?.name ?? 'Unknown'}\n'
                      'Crops: $crops'
                      '${farm.location != null ? '\n${farm.location}' : ''}',
                    ),
                    isThreeLine: true,
                    trailing: Switch(
                      value: farm.isActive,
                      onChanged: (_) async {
                        await _farmRepo.toggleFarmStatus(
                          farm.id,
                          _actorName,
                        );
                        _loadData();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddFarmDialog,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_location_alt),
        label: const Text('Add Farm'),
      ),
    );
  }
}
