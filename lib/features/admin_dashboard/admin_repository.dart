import 'package:isar/isar.dart';
import 'action_log.dart'; // Import the Isar model we created

class AdminRepository {
  // We pass the Isar instance into the repository
  final Isar isar;

  AdminRepository(this.isar);

  // Here is the function from Step 4
  Future<void> logAdminAction(String admin, String type, String details) async {
    final newLog = ActionLog()
      ..adminName = admin
      ..actionType = type
      ..notes = details
      ..timestamp = DateTime.now();

    // Write to Isar database synchronously
    await isar.writeTxn(() async {
      await isar.actionLogs.put(newLog);
    });
  }

  // Fetches all logs and returns them as a list
  Future<List<ActionLog>> getAllLogs() async {
    // .where().findAll() queries the entire ActionLog collection
    final logs = await isar.actionLogs.where().findAll();

    // Reverse the list so the newest logs show up first
    return logs.reversed.toList();
  }
}
