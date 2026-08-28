import 'package:isar/isar.dart';

part 'action_log.g.dart';

/// Optional local audit trail (no hard deletes for inventory — P12).
@Collection(accessor: 'actionLogs')
class ActionLog {
  Id id = Isar.autoIncrement;

  @Index()
  late String actorRemoteId;

  late String action;

  late String entityType;

  String? entityRemoteId;

  String? detailJson;

  late DateTime createdAt;

  static ActionLog create({
    required String actorRemoteId,
    required String action,
    required String entityType,
    String? entityRemoteId,
    String? detailJson,
  }) {
    return ActionLog()
      ..actorRemoteId = actorRemoteId
      ..action = action
      ..entityType = entityType
      ..entityRemoteId = entityRemoteId
      ..detailJson = detailJson
      ..createdAt = DateTime.now().toUtc();
  }
}
