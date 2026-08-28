import 'package:isar/isar.dart';

import '../constants/quality_presets.dart';
import '../models/action_log.dart';
import '../models/enums.dart';
import '../models/stall_order.dart';
import '../models/user_profile.dart';
import '../sync/outbox_repository.dart';
import '../utils/provisional_id.dart';

/// Stall orders — local CRUD + sync enqueue.
///
/// Conflict: **stall wins own orders** (DECISIONS P21).
/// Cancel only while [OrderStatus.pending] (P20).
class OrderRepository {
  OrderRepository(this.isar) : _outbox = OutboxRepository(isar);

  final Isar isar;
  final OutboxRepository _outbox;

  Future<List<StallOrder>> listAll() async {
    return isar.stallOrders.where().findAll();
  }

  Future<List<StallOrder>> listPending() async {
    return isar.stallOrders
        .filter()
        .statusEqualTo(OrderStatus.pending)
        .sortByNeededBy()
        .findAll();
  }

  Future<List<StallOrder>> listForStall(String stallRemoteId) async {
    return isar.stallOrders
        .filter()
        .stallRemoteIdEqualTo(stallRemoteId)
        .sortByCreatedAtDesc()
        .findAll();
  }

  Future<StallOrder?> findByRemoteId(String remoteId) async {
    return isar.stallOrders.filter().remoteIdEqualTo(remoteId).findFirst();
  }

  /// Create order with pin snapshot from stall profile (J3-S1).
  Future<StallOrder> createOrder({
    required String stallRemoteId,
    required double kg,
    required String qualityPresetKey,
    required DateTime neededBy,
    String? seriesRemoteId,
  }) async {
    if (kg <= 0) {
      throw ArgumentError('kg must be > 0');
    }
    if (!QualityPresets.isValidKey(qualityPresetKey)) {
      throw ArgumentError('Unknown quality preset: $qualityPresetKey');
    }

    final stall = await isar.userProfiles
        .filter()
        .remoteIdEqualTo(stallRemoteId)
        .findFirst();
    if (stall == null) {
      throw StateError('Stall profile not found: $stallRemoteId');
    }
    if (!stall.hasDeliveryPin) {
      throw StateError('Delivery pin required before ordering.');
    }
    if (stall.stallPseudonym == null || stall.stallPseudonym!.isEmpty) {
      throw StateError('Stall pseudonym required.');
    }

    final now = DateTime.now().toUtc();
    final order = StallOrder()
      ..remoteId = newProvisionalId('ord')
      ..stallRemoteId = stallRemoteId
      ..stallPseudonym = stall.stallPseudonym!
      ..kg = kg
      ..qualityPresetKey = qualityPresetKey
      ..neededBy = neededBy.toUtc()
      ..status = OrderStatus.pending
      ..pinLat = stall.pinLat!
      ..pinLng = stall.pinLng!
      ..pinAddressLabel = stall.pinAddressLabel
      ..seriesRemoteId = seriesRemoteId
      ..createdAt = now
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.stallOrders.put(order);
      await _outbox.enqueue(
        entityType: SyncEntityType.stallOrder,
        localEntityId: order.id,
        remoteId: order.remoteId,
        operation: SyncOp.create,
        payload: _payload(order),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: stallRemoteId,
          action: 'order.create',
          entityType: 'stallOrder',
          entityRemoteId: order.remoteId,
        ),
      );
    });

    return order;
  }

  /// Cancel while pending only — no in-place edit (P20 / B13).
  Future<StallOrder> cancelPending({
    required String orderRemoteId,
    required String stallRemoteId,
  }) async {
    final order = await findByRemoteId(orderRemoteId);
    if (order == null) {
      throw StateError('Order not found: $orderRemoteId');
    }
    if (order.stallRemoteId != stallRemoteId) {
      throw StateError('Stall may only cancel own orders.');
    }
    if (!order.canCancel) {
      throw StateError('Cancel allowed only while pending.');
    }

    final now = DateTime.now().toUtc();
    order
      ..status = OrderStatus.cancelled
      ..cancelledAt = now
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.stallOrders.put(order);
      await _outbox.enqueue(
        entityType: SyncEntityType.stallOrder,
        localEntityId: order.id,
        remoteId: order.remoteId,
        operation: SyncOp.update,
        payload: _payload(order),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: stallRemoteId,
          action: 'order.cancel',
          entityType: 'stallOrder',
          entityRemoteId: order.remoteId,
        ),
      );
    });

    return order;
  }

  /// Provider advances status (dispatch / deliver). Does not overwrite stall
  /// cancel while still racing — Wave 1+ merge uses field policy.
  Future<StallOrder> advanceStatus({
    required String orderRemoteId,
    required OrderStatus next,
    required String actorRemoteId,
  }) async {
    if (next == OrderStatus.cancelled || next == OrderStatus.pending) {
      throw ArgumentError('Use cancelPending for cancel; cannot reset to pending.');
    }
    final order = await findByRemoteId(orderRemoteId);
    if (order == null) {
      throw StateError('Order not found: $orderRemoteId');
    }
    if (order.status == OrderStatus.cancelled) {
      throw StateError('Cancelled order cannot advance.');
    }

    order
      ..status = next
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.stallOrders.put(order);
      await _outbox.enqueue(
        entityType: SyncEntityType.stallOrder,
        localEntityId: order.id,
        remoteId: order.remoteId,
        operation: SyncOp.update,
        payload: _payload(order),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: actorRemoteId,
          action: 'order.status.${next.name}',
          entityType: 'stallOrder',
          entityRemoteId: order.remoteId,
        ),
      );
    });

    return order;
  }

  Map<String, Object?> _payload(StallOrder o) => {
        'id': o.remoteId,
        'stall_id': o.stallRemoteId,
        'stall_pseudonym': o.stallPseudonym,
        'kg': o.kg,
        'quality_preset_key': o.qualityPresetKey,
        'needed_by': o.neededBy.toIso8601String(),
        'status': o.status.name,
        'pin_lat': o.pinLat,
        'pin_lng': o.pinLng,
        'pin_address_label': o.pinAddressLabel,
        'series_id': o.seriesRemoteId,
        'created_at': o.createdAt.toIso8601String(),
        'updated_at': o.updatedAt.toIso8601String(),
        'cancelled_at': o.cancelledAt?.toIso8601String(),
      };
}
