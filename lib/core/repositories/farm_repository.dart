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
    required String actorPerformingAction,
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

    final auditLog = ActionLog.create(
      actorName: actorPerformingAction,
      actionType: ActionType.farmerRegistered,
      notes: 'New Farmer: $name ($phone)',
    );

    await isar.writeTxn(() async {
      await isar.userAccounts.put(newFarmer);
      await isar.actionLogs.put(auditLog);
    });
  }

  Future<void> addFarm({
    required int farmerId,
    required String name,
    required List<CropType> crops,
    required String actorPerformingAction,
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
      ..approvalStatus = ApprovalStatus.pending
      ..isActive = true;

    final cropList = crops.map((c) => c.name).join(', ');
    final auditLog = ActionLog.create(
      actorName: actorPerformingAction,
      actionType: ActionType.farmRegistered,
      notes: 'Farm: $name for ${farmer.name} — Crops: $cropList',
    );

    await isar.writeTxn(() async {
      await isar.farms.put(newFarm);
      await isar.actionLogs.put(auditLog);
    });
  }

  /// Farmer self-service: create a farm that starts as [ApprovalStatus.pending].
  Future<void> submitFarmByFarmer({
    required int farmerId,
    required String name,
    required List<CropType> crops,
    String? location,
  }) async {
    final farmer = await getFarmerById(farmerId);
    if (farmer == null) {
      throw ArgumentError('Farmer not found or invalid role.');
    }
    if (farmer.status != UserStatus.active) {
      throw ArgumentError('Only verified farmers can add farms.');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError('Farm name is required.');
    }
    if (crops.isEmpty) {
      throw ArgumentError('Select at least one crop.');
    }

    final trimmedName = name.trim();
    final newFarm = Farm()
      ..name = trimmedName
      ..location = location?.trim()
      ..farmerId = farmerId
      ..crops = List<CropType>.from(crops)
      ..registeredAt = DateTime.now()
      ..approvalStatus = ApprovalStatus.pending
      ..isActive = false;

    final cropList = crops.map((c) => c.name).join(', ');
    final auditLog = ActionLog.create(
      actorName: farmer.name,
      actionType: ActionType.farmSubmitted,
      notes: 'Farm: $trimmedName — Crops: $cropList (pending review)',
    );

    await isar.writeTxn(() async {
      await isar.farms.put(newFarm);
      await isar.actionLogs.put(auditLog);
    });
  }

  Future<void> toggleFarmStatus(
    int farmId,
    String actorPerformingAction,
  ) async {
    await isar.writeTxn(() async {
      final farm = await isar.farms.get(farmId);
      if (farm == null) return;

      farm.isActive = !farm.isActive;
      await isar.farms.put(farm);

      final farmer = await isar.userAccounts.get(farm.farmerId);
      final auditLog = ActionLog.create(
        actorName: actorPerformingAction,
        actionType: farm.isActive
            ? ActionType.farmActivated
            : ActionType.farmDeactivated,
        notes: 'Farm: ${farm.name} (${farmer?.name ?? 'Unknown farmer'})',
      );

      await isar.actionLogs.put(auditLog);
    });
  }
}
