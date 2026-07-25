import 'package:isar/isar.dart';

part 'action_log.g.dart';

@collection
class ActionLog {
  Id id = Isar.autoIncrement;

  @Index()
  late String adminName;

  late String actionType;

  late String notes;

  late DateTime timestamp;
}
