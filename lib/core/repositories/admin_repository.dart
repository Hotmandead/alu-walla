import 'package:isar/isar.dart';
import '../models/action_log.dart';

class AdminRepository {
  final Isar isar;

  AdminRepository(this.isar);

  Future<void> logAdminAction(String admin, String type, String details) async {
    final newLog = ActionLog()
      ..adminName = admin
      ..actionType = type
      ..notes = details
      ..timestamp = DateTime.now();

    await isar.writeTxn(() async {
      await isar.actionLogs.put(newLog);
    });
  }

  Future<List<ActionLog>> getAllLogs() async {
    final logs = await isar.actionLogs.where().findAll();
    return logs.reversed.toList();
  }
}
