import 'package:isar/isar.dart';

import '../models/action_log.dart';
import '../models/farm.dart';
import '../models/user_account.dart';

class FarmRepository {
  final Isar isar;

  FarmRepository(this.isar);

  Future<List<UserAccount>> getAllFarmers() async {
    return isar.userAccounts.filter().roleEqualTo(UserRole.farmer).findAll();
  }

  Future<List<Farm>> getAllFarms() async {
    return isar.farms.where().findAll();
  }

  Future<List<Farm>> getFarmsByFarmer(int farmerId) async {
    return isar.farms.filter().farmerIdEqualTo(farmerId).findAll();
  }

  Future<UserAccount?> getFarmerById(int farmerId) async {
    final user = await isar.userAccounts.get(farmerId);
    if (user == null || user.role != UserRole.farmer) return null;
    return user;
  }

  Future<void> addFarmer({
    required String name,
    required String phone,
    required String adminPerformingAction,
  }) async {
    final existing = await isar.userAccounts.getByPhone(phone);
    if (existing != null) {
      throw ArgumentError(
        'Phone number already registered, please use a different number.',
      );
    }

    final newFarmer = UserAccount()
      ..name = name
      ..phone = phone
      ..role = UserRole.farmer
      ..status = UserStatus.active;

    final auditLog = ActionLog()
      ..adminName = adminPerformingAction
      ..actionType = 'FARMER_REGISTERED'
      ..notes = 'New Farmer: $name ($phone)'
      ..timestamp = DateTime.now();

    await isar.writeTxn(() async {
      await isar.userAccounts.put(newFarmer);
      await isar.actionLogs.put(auditLog);
    });
  }

  Future<void> addFarm({
    required int farmerId,
    required String name,
    required List<CropType> crops,
    required String adminPerformingAction,
    String? location,
  }) async {
    final farmer = await getFarmerById(farmerId);
    if (farmer == null) {
      throw ArgumentError('Farmer not found or invalid role.');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError('Farm name is required.');
    }
    if (crops.isEmpty) {
      throw ArgumentError('Select at least one crop.');
    }

    final newFarm = Farm()
      ..name = name.trim()
      ..location = location?.trim()
      ..farmerId = farmerId
      ..crops = crops
      ..registeredAt = DateTime.now()
      ..isActive = true;

    final cropList = crops.map((c) => c.name).join(', ');
    final auditLog = ActionLog()
      ..adminName = adminPerformingAction
      ..actionType = 'FARM_REGISTERED'
      ..notes = 'Farm: $name for ${farmer.name} — Crops: $cropList'
      ..timestamp = DateTime.now();

    await isar.writeTxn(() async {
      await isar.farms.put(newFarm);
      await isar.actionLogs.put(auditLog);
    });
  }

  Future<void> toggleFarmStatus(
    int farmId,
    String adminPerformingAction,
  ) async {
    await isar.writeTxn(() async {
      final farm = await isar.farms.get(farmId);
      if (farm == null) return;

      farm.isActive = !farm.isActive;
      await isar.farms.put(farm);

      final farmer = await isar.userAccounts.get(farm.farmerId);
      final auditLog = ActionLog()
        ..adminName = adminPerformingAction
        ..actionType = farm.isActive ? 'FARM_ACTIVATED' : 'FARM_DEACTIVATED'
        ..notes = 'Farm: ${farm.name} (${farmer?.name ?? 'Unknown farmer'})'
        ..timestamp = DateTime.now();

      await isar.actionLogs.put(auditLog);
    });
  }
}
