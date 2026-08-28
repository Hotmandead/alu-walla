import 'package:isar/isar.dart';

import '../constants/quality_presets.dart';
import '../models/action_log.dart';
import '../models/enums.dart';
import '../models/recurring_series.dart';
import '../sync/outbox_repository.dart';
import '../utils/provisional_id.dart';

/// Recurring order series (hourly / daily / custom every N days).
class RecurringSeriesRepository {
  RecurringSeriesRepository(this.isar) : _outbox = OutboxRepository(isar);

  final Isar isar;
  final OutboxRepository _outbox;

  Future<List<RecurringSeries>> listForStall(String stallRemoteId) async {
    return isar.recurringSeries
        .filter()
        .stallRemoteIdEqualTo(stallRemoteId)
        .findAll();
  }

  Future<List<RecurringSeries>> listActive() async {
    return isar.recurringSeries
        .filter()
        .statusEqualTo(SeriesStatus.active)
        .findAll();
  }

  Future<RecurringSeries?> findByRemoteId(String remoteId) async {
    return isar.recurringSeries
        .filter()
        .remoteIdEqualTo(remoteId)
        .findFirst();
  }

  Future<RecurringSeries> createSeries({
    required String stallRemoteId,
    required RecurrenceCadence cadence,
    required double kg,
    required String qualityPresetKey,
    int? everyNDays,
    DateTime? firstNeededBy,
  }) async {
    if (kg <= 0) throw ArgumentError('kg must be > 0');
    if (!QualityPresets.isValidKey(qualityPresetKey)) {
      throw ArgumentError('Unknown quality preset: $qualityPresetKey');
    }
    if (cadence == RecurrenceCadence.customNDays) {
      if (everyNDays == null || everyNDays < 1) {
        throw ArgumentError('everyNDays required for custom cadence');
      }
    }

    final now = DateTime.now().toUtc();
    final series = RecurringSeries()
      ..remoteId = newProvisionalId('series')
      ..stallRemoteId = stallRemoteId
      ..cadence = cadence
      ..everyNDays = cadence == RecurrenceCadence.customNDays ? everyNDays : null
      ..kg = kg
      ..qualityPresetKey = qualityPresetKey
      ..status = SeriesStatus.active
      ..nextNeededBy = (firstNeededBy ?? now).toUtc()
      ..createdAt = now
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.recurringSeries.put(series);
      await _outbox.enqueue(
        entityType: SyncEntityType.recurringSeries,
        localEntityId: series.id,
        remoteId: series.remoteId,
        operation: SyncOp.create,
        payload: _payload(series),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: stallRemoteId,
          action: 'series.create',
          entityType: 'recurringSeries',
          entityRemoteId: series.remoteId,
        ),
      );
    });

    return series;
  }

  Future<RecurringSeries> setStatus({
    required String seriesRemoteId,
    required String stallRemoteId,
    required SeriesStatus status,
  }) async {
    final series = await findByRemoteId(seriesRemoteId);
    if (series == null) {
      throw StateError('Series not found: $seriesRemoteId');
    }
    if (series.stallRemoteId != stallRemoteId) {
      throw StateError('Stall may only pause/cancel own series.');
    }

    series
      ..status = status
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.recurringSeries.put(series);
      await _outbox.enqueue(
        entityType: SyncEntityType.recurringSeries,
        localEntityId: series.id,
        remoteId: series.remoteId,
        operation: SyncOp.update,
        payload: _payload(series),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: stallRemoteId,
          action: 'series.${status.name}',
          entityType: 'recurringSeries',
          entityRemoteId: series.remoteId,
        ),
      );
    });

    return series;
  }

  Map<String, Object?> _payload(RecurringSeries s) => {
        'id': s.remoteId,
        'stall_id': s.stallRemoteId,
        'cadence': s.cadence.name,
        'every_n_days': s.everyNDays,
        'kg': s.kg,
        'quality_preset_key': s.qualityPresetKey,
        'status': s.status.name,
        'next_needed_by': s.nextNeededBy?.toIso8601String(),
        'created_at': s.createdAt.toIso8601String(),
        'updated_at': s.updatedAt.toIso8601String(),
      };
}
