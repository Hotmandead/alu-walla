import 'package:isar/isar.dart';
import '../models/action_log.dart';

class AdminRepository {
  final Isar isar;

  AdminRepository(this.isar);

  Future<void> logAction(
    String actorName,
    ActionType type,
    String details,
  ) async {
    final newLog = ActionLog.create(
      actorName: actorName,
      actionType: type,
      notes: details,
    );

    await isar.writeTxn(() async {
      await isar.actionLogs.put(newLog);
    });
  }

  Future<List<ActionLog>> getAllLogs() async {
    final logs = await isar.actionLogs.where().findAll();
    return logs.reversed.toList();
  }
}
