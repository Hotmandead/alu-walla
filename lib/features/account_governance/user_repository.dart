import 'package:isar/isar.dart';
import 'user_account.dart';
import '../admin_dashboard/action_log.dart'; // To log security events

class UserRepository {
  final Isar isar;

  UserRepository(this.isar);

  /// Fetches all registered users
  Future<List<UserAccount>> getAllUsers() async {
    return await isar.userAccounts.where().findAll();
  }

  /// Registers a new user in the system
  Future<void> addUser({
    required String name,
    required String phone,
    required UserRole role,
    String? stallId,
  }) async {
    final newUser = UserAccount()
      ..name = name
      ..phone = phone
      ..role = role
      ..status = UserStatus.active
      ..assignedStallId = stallId;

    await isar.writeTxn(() async {
      await isar.userAccounts.put(newUser);
    });
  }

  /// Toggles a user between Active and Blocked, and logs the action
  Future<void> toggleUserStatus(
    int userId,
    String adminPerformingAction,
  ) async {
    await isar.writeTxn(() async {
      final user = await isar.userAccounts.get(userId);
      if (user != null) {
        // Toggle the status
        final newStatus = user.status == UserStatus.active
            ? UserStatus.blocked
            : UserStatus.active;

        user.status = newStatus;
        await isar.userAccounts.put(user);

        // Automatically log this security event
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
