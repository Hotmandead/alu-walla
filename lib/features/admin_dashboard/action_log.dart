import 'package:isar/isar.dart';

// This directive tells the build_runner to generate the Isar code here
part 'action_log.g.dart';

@collection
class ActionLog {
  Id id = Isar.autoIncrement; // Auto-incrementing ID for local storage

  @Index() // Indexing this field makes searching by user much faster
  late String adminName;

  late String actionType; // e.g., 'MANUAL_OVERRIDE', 'USER_BLOCKED'

  late String notes;

  late DateTime timestamp;
}
