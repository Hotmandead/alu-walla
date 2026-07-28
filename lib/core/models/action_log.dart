import 'package:isar/isar.dart';

part 'action_log.g.dart';

/// Audit event kinds written with every logged mutation.
enum ActionType {
  farmerSignedUp,
  farmerRegistered,
  farmerVerified,
  farmerRestored,
  farmerBlocked,
  accountCreated,
  accountBlocked,
  accountRestored,
  farmRegistered,
  farmSubmitted,
  farmActivated,
  farmDeactivated,
  accountArchived,
  accountRestoredFromArchive,
}

@collection
class ActionLog {
  Id id = Isar.autoIncrement;

  @Index()
  late String actorName;

  @enumerated
  late ActionType actionType;

  late String notes;

  late DateTime timestamp;

  ActionLog();

  factory ActionLog.create({
    required String actorName,
    required ActionType actionType,
    required String notes,
  }) {
    return ActionLog()
      ..actorName = actorName
      ..actionType = actionType
      ..notes = notes
      ..timestamp = DateTime.now();
  }
}
