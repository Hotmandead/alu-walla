import 'package:isar/isar.dart';

import 'enums.dart';

part 'sync_outbox_entry.g.dart';

/// Offline write queue entry → flush to Supabase when online.
@Collection(accessor: 'syncOutbox')
class SyncOutboxEntry {
  Id id = Isar.autoIncrement;

  @enumerated
  late SyncEntityType entityType;

  /// Local Isar id of the mutated entity.
  late int localEntityId;

  String? remoteId;

  @enumerated
  late SyncOp operation;

  /// JSON payload snapshot for push (entity fields).
  late String payloadJson;

  @enumerated
  @Index()
  late OutboxStatus status;

  int attempts = 0;
  String? lastError;
  late DateTime createdAt;
  DateTime? lastAttemptAt;
}
