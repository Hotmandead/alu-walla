import 'package:isar/isar.dart';

import '../models/action_log.dart';

/// Read/write local action logs (optional audit).
class ActionLogRepository {
  ActionLogRepository(this.isar);

  final Isar isar;

  Future<List<ActionLog>> recent({int limit = 100}) async {
    return isar.actionLogs.where().sortByCreatedAtDesc().limit(limit).findAll();
  }

  Future<List<ActionLog>> forEntity({
    required String entityType,
    String? entityRemoteId,
  }) async {
    final all = await isar.actionLogs
        .filter()
        .entityTypeEqualTo(entityType)
        .findAll();
    if (entityRemoteId == null) return all;
    return all.where((e) => e.entityRemoteId == entityRemoteId).toList();
  }
}
