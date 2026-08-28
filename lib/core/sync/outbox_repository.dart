import 'dart:convert';

import 'package:isar/isar.dart';

import '../models/enums.dart';
import '../models/sync_outbox_entry.dart';

/// Local CRUD for the offline write queue.
class OutboxRepository {
  OutboxRepository(this.isar);

  final Isar isar;

  /// Enqueue inside an existing [Isar.writeTxn] when possible.
  Future<SyncOutboxEntry> enqueue({
    required SyncEntityType entityType,
    required int localEntityId,
    String? remoteId,
    required SyncOp operation,
    required Map<String, Object?> payload,
  }) async {
    final entry = SyncOutboxEntry()
      ..entityType = entityType
      ..localEntityId = localEntityId
      ..remoteId = remoteId
      ..operation = operation
      ..payloadJson = jsonEncode(payload)
      ..status = OutboxStatus.pending
      ..attempts = 0
      ..createdAt = DateTime.now().toUtc();

    await isar.syncOutbox.put(entry);
    return entry;
  }

  Future<List<SyncOutboxEntry>> pending({int limit = 50}) async {
    return isar.syncOutbox
        .filter()
        .statusEqualTo(OutboxStatus.pending)
        .sortByCreatedAt()
        .limit(limit)
        .findAll();
  }

  Future<List<SyncOutboxEntry>> allPendingAndFailed() async {
    final pending = await isar.syncOutbox
        .filter()
        .statusEqualTo(OutboxStatus.pending)
        .findAll();
    final failed = await isar.syncOutbox
        .filter()
        .statusEqualTo(OutboxStatus.failed)
        .findAll();
    return [...pending, ...failed]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> markInFlight(Id id) async {
    await isar.writeTxn(() async {
      final e = await isar.syncOutbox.get(id);
      if (e == null) return;
      e
        ..status = OutboxStatus.inFlight
        ..lastAttemptAt = DateTime.now().toUtc()
        ..attempts = e.attempts + 1;
      await isar.syncOutbox.put(e);
    });
  }

  Future<void> markDone(Id id) async {
    await isar.writeTxn(() async {
      final e = await isar.syncOutbox.get(id);
      if (e == null) return;
      e.status = OutboxStatus.done;
      await isar.syncOutbox.put(e);
    });
  }

  Future<void> markFailed(Id id, String error) async {
    await isar.writeTxn(() async {
      final e = await isar.syncOutbox.get(id);
      if (e == null) return;
      e
        ..status = OutboxStatus.failed
        ..lastError = error
        ..lastAttemptAt = DateTime.now().toUtc();
      await isar.syncOutbox.put(e);
    });
  }
}
