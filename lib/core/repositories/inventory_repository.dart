import 'package:isar/isar.dart';

import '../constants/quality_presets.dart';
import '../models/action_log.dart';
import '../models/enums.dart';
import '../models/inventory_line.dart';
import '../sync/outbox_repository.dart';
import '../utils/provisional_id.dart';

/// Provider inventory lines (local + sync enqueue).
///
/// Conflict: **provider wins** inventory (DECISIONS P21).
/// Visible list = kg > 0 only (P12); zero-kg retained, not hard-deleted.
class InventoryRepository {
  InventoryRepository(this.isar) : _outbox = OutboxRepository(isar);

  final Isar isar;
  final OutboxRepository _outbox;

  /// Active stock only (auto-hide at 0 kg).
  Future<List<InventoryLine>> listVisible({String? providerRemoteId}) async {
    final q = isar.inventoryLines.filter().kgGreaterThan(0);
    if (providerRemoteId != null) {
      return q.providerRemoteIdEqualTo(providerRemoteId).findAll();
    }
    return q.findAll();
  }

  /// All lines including depleted (audit / history).
  Future<List<InventoryLine>> listAll({String? providerRemoteId}) async {
    if (providerRemoteId != null) {
      return isar.inventoryLines
          .filter()
          .providerRemoteIdEqualTo(providerRemoteId)
          .findAll();
    }
    return isar.inventoryLines.where().findAll();
  }

  Future<InventoryLine?> findByRemoteId(String remoteId) async {
    return isar.inventoryLines.filter().remoteIdEqualTo(remoteId).findFirst();
  }

  Future<InventoryLine> upsertLine({
    required String providerRemoteId,
    required String qualityPresetKey,
    required double kg,
    String? remoteId,
    String? actorRemoteId,
  }) async {
    if (!QualityPresets.isValidKey(qualityPresetKey)) {
      throw ArgumentError('Unknown quality preset: $qualityPresetKey');
    }
    if (kg < 0) {
      throw ArgumentError('kg must be >= 0');
    }

    final now = DateTime.now().toUtc();
    InventoryLine? existing;
    if (remoteId != null) {
      existing = await findByRemoteId(remoteId);
    }

    final line = existing ??
        (InventoryLine()
          ..remoteId = remoteId ?? newProvisionalId('inv')
          ..providerRemoteId = providerRemoteId
          ..createdAt = now);

    line
      ..qualityPresetKey = qualityPresetKey
      ..kg = kg
      ..providerRemoteId = providerRemoteId
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.inventoryLines.put(line);
      await _outbox.enqueue(
        entityType: SyncEntityType.inventoryLine,
        localEntityId: line.id,
        remoteId: line.remoteId,
        operation: existing == null ? SyncOp.create : SyncOp.update,
        payload: _payload(line),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: actorRemoteId ?? providerRemoteId,
          action: existing == null ? 'inventory.create' : 'inventory.update',
          entityType: 'inventoryLine',
          entityRemoteId: line.remoteId,
          detailJson: '{"kg":$kg,"quality":"$qualityPresetKey"}',
        ),
      );
    });

    return line;
  }

  /// Set kg to 0 → line auto-hides; retained for audit (no hard delete).
  Future<InventoryLine> depleteLine({
    required String remoteId,
    String? actorRemoteId,
  }) async {
    final line = await findByRemoteId(remoteId);
    if (line == null) {
      throw StateError('Inventory line not found: $remoteId');
    }
    return upsertLine(
      providerRemoteId: line.providerRemoteId,
      qualityPresetKey: line.qualityPresetKey,
      kg: 0,
      remoteId: line.remoteId,
      actorRemoteId: actorRemoteId,
    );
  }

  Map<String, Object?> _payload(InventoryLine line) => {
        'id': line.remoteId,
        'provider_id': line.providerRemoteId,
        'quality_preset_key': line.qualityPresetKey,
        'kg': line.kg,
        'created_at': line.createdAt.toIso8601String(),
        'updated_at': line.updatedAt.toIso8601String(),
      };
}
