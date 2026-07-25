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
}
