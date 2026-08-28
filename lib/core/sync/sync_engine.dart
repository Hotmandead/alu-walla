import 'dart:convert';

import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/supabase_config.dart';
import '../models/enums.dart';
import '../models/sync_outbox_entry.dart';
import 'outbox_repository.dart';
import 'sync_conflict_policy.dart';

/// Offline write queue → flush when online.
///
/// Conflict rules: see [SyncConflictPolicy] (provider wins inventory;
/// stall wins own orders + delivery pin).
///
/// Remote push/pull is structured for Supabase tables; while
/// [SupabaseConfig.isPlaceholder] is true, flush marks entries failed with a
/// clear stub message instead of inventing remote success.
class SyncEngine {
  SyncEngine(this.isar) : outbox = OutboxRepository(isar);

  final Isar isar;
  final OutboxRepository outbox;

  SupabaseClient get client => Supabase.instance.client;

  /// Attempt to push pending outbox rows. Returns count successfully marked done.
  Future<int> flushOutbox() async {
    if (SupabaseConfig.isPlaceholder) {
      // Structure ready; do not pretend remote write succeeded.
      return 0;
    }

    final pending = await outbox.pending();
    var done = 0;

    for (final entry in pending) {
      await outbox.markInFlight(entry.id);
      try {
        await _pushEntry(entry);
        await outbox.markDone(entry.id);
        done++;
      } catch (e) {
        await outbox.markFailed(entry.id, e.toString());
      }
    }
    return done;
  }

  /// Pull remote SoR into Isar (stub until tables + auth session exist).
  ///
  /// Apply [SyncConflictPolicy] when merging: inventory from provider/remote
  /// overwrites local cache after successful sync; stall-owned order/pin
  /// pending outbox entries take precedence over older remote copies.
  Future<void> pullRemote() async {
    if (SupabaseConfig.isPlaceholder) return;
    // Wave 1+: SELECT from profiles / inventory_lines / stall_orders / …
    // and upsert into Isar with conflict policy above.
  }

  Future<void> _pushEntry(SyncOutboxEntry entry) async {
    final table = _tableFor(entry.entityType);
    final payload = jsonDecode(entry.payloadJson) as Map<String, dynamic>;

    switch (entry.operation) {
      case SyncOp.create:
      case SyncOp.update:
        await client.from(table).upsert(payload);
      case SyncOp.delete:
        // Soft-delete preferred for inventory (P12). Hard delete only if SoR allows.
        final remoteId = entry.remoteId ?? payload['remote_id'] as String?;
        if (remoteId == null) {
          throw StateError('delete requires remote_id for $table');
        }
        await client.from(table).delete().eq('id', remoteId);
    }
  }

  static String _tableFor(SyncEntityType type) {
    switch (type) {
      case SyncEntityType.userProfile:
        return 'profiles';
      case SyncEntityType.inventoryLine:
        return 'inventory_lines';
      case SyncEntityType.stallOrder:
        return 'stall_orders';
      case SyncEntityType.recurringSeries:
        return 'recurring_series';
    }
  }
}
