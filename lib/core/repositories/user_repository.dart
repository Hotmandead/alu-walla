import 'package:isar/isar.dart';
import '../models/action_log.dart';
import '../models/user_account.dart';

class UserRepository {
  final Isar isar;

  UserRepository(this.isar);

  Future<List<UserAccount>> getAllUsers() async {
    return await isar.userAccounts.where().findAll();
  }

  Future<UserAccount?> findByPhone(String phone) async {
    return isar.userAccounts.getByPhone(phone);
  }

  /// Self-service farmer signup. Starts as [UserStatus.pending] until admin verifies.
  Future<UserAccount> signUpFarmer({
    required String name,
    required String phone,
  }) async {
    final trimmedName = name.trim();
    final trimmedPhone = phone.trim();

    if (trimmedName.isEmpty) {
      throw ArgumentError('Name is required.');
    }
    if (trimmedPhone.length < 11) {
      throw ArgumentError('Please enter a valid 11-digit phone number.');
    }

    final existing = await findByPhone(trimmedPhone);
    if (existing != null) {
      throw ArgumentError('This phone number is already registered.');
    }

    final farmer = UserAccount()
      ..name = trimmedName
      ..phone = trimmedPhone
      ..role = UserRole.farmer
      ..status = UserStatus.pending;

    final auditLog = ActionLog()
      ..adminName = 'self'
      ..actionType = 'FARMER_SIGNED_UP'
      ..notes = 'Farmer signup: $trimmedName ($trimmedPhone)'
      ..timestamp = DateTime.now();

    await isar.writeTxn(() async {
      await isar.userAccounts.put(farmer);
      await isar.actionLogs.put(auditLog);
    });

    return farmer;
  }

  /// Dev helper: ensure demo admin phone always works for the auth stub.
  Future<void> seedDemoAdminIfNeeded() async {
    const demoPhone = '03000000000';
    final existing = await findByPhone(demoPhone);
    if (existing != null) {
      if (existing.role == UserRole.admin &&
          existing.status == UserStatus.active) {
        return;
      }
      await isar.writeTxn(() async {
        existing
          ..role = UserRole.admin
          ..status = UserStatus.active
          ..name = existing.name.isEmpty ? 'Demo Admin' : existing.name;
        await isar.userAccounts.put(existing);
      });
      return;
    }

    final admin = UserAccount()
      ..name = 'Demo Admin'
      ..phone = demoPhone
      ..role = UserRole.admin
      ..status = UserStatus.active;

    await isar.writeTxn(() async {
      await isar.userAccounts.put(admin);
    });
  }

  Future<void> addUser({
    required String name,
    required String phone,
    required UserRole role,
    required String adminPerformingAction,
    String? stallId,
  }) async {
    final existing = await findByPhone(phone);
    if (existing != null) {
      throw ArgumentError(
        'Phone number already registered to ${existing.name} (${existing.role.name}).',
      );
    }

    final newUser = UserAccount()
      ..name = name
      ..phone = phone
      ..role = role
      ..status = UserStatus.active
      ..assignedStallId = stallId;

    final auditLog = ActionLog()
      ..adminName = adminPerformingAction
      ..actionType = 'ACCOUNT_CREATED'
      ..notes = 'New User: $name ($phone), Role: $role'
      ..timestamp = DateTime.now();

    await isar.writeTxn(() async {
      await isar.userAccounts.put(newUser);
      await isar.actionLogs.put(auditLog);
    });
  }

  Future<void> toggleUserStatus(
    int userId,
    String adminPerformingAction,
  ) async {
    await isar.writeTxn(() async {
      final user = await isar.userAccounts.get(userId);
      if (user != null) {
        final newStatus = user.status == UserStatus.active
            ? UserStatus.blocked
            : UserStatus.active;

        user.status = newStatus;
        await isar.userAccounts.put(user);

        final auditLog = ActionLog()
          ..adminName = adminPerformingAction
          ..actionType = newStatus == UserStatus.blocked
              ? 'ACCOUNT_BLOCKED'
              : 'ACCOUNT_RESTORED'
          ..notes = 'Target User: ${user.name} (${user.phone})'
          ..timestamp = DateTime.now();

        await isar.actionLogs.put(auditLog);
      }
    });
  }

  /// Admin verifies a pending farmer (or restores a blocked one) → [UserStatus.active].
  Future<void> activateFarmer({
    required int farmerId,
    required String adminPerformingAction,
  }) async {
    await isar.writeTxn(() async {
      final user = await isar.userAccounts.get(farmerId);
      if (user == null || user.role != UserRole.farmer) {
        throw ArgumentError('Farmer not found.');
      }
      if (user.status == UserStatus.active) return;

      final wasPending = user.status == UserStatus.pending;
      user.status = UserStatus.active;
      await isar.userAccounts.put(user);

      final auditLog = ActionLog()
        ..adminName = adminPerformingAction
        ..actionType = wasPending ? 'FARMER_VERIFIED' : 'FARMER_RESTORED'
        ..notes = 'Farmer: ${user.name} (${user.phone})'
        ..timestamp = DateTime.now();

      await isar.actionLogs.put(auditLog);
    });
  }

  /// Admin blocks an active farmer → [UserStatus.blocked].
  Future<void> deactivateFarmer({
    required int farmerId,
    required String adminPerformingAction,
  }) async {
    await isar.writeTxn(() async {
      final user = await isar.userAccounts.get(farmerId);
      if (user == null || user.role != UserRole.farmer) {
        throw ArgumentError('Farmer not found.');
      }
      if (user.status == UserStatus.blocked) return;

      user.status = UserStatus.blocked;
      await isar.userAccounts.put(user);

      final auditLog = ActionLog()
        ..adminName = adminPerformingAction
        ..actionType = 'FARMER_BLOCKED'
        ..notes = 'Farmer: ${user.name} (${user.phone})'
        ..timestamp = DateTime.now();

      await isar.actionLogs.put(auditLog);
    });
  }
}
