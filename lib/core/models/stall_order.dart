import 'package:isar/isar.dart';

import 'enums.dart';

part 'stall_order.g.dart';

/// Stall potato order (J3). Pin fields are an immutable snapshot at confirm.
@Collection(accessor: 'stallOrders')
class StallOrder {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String remoteId;

  @Index()
  late String stallRemoteId;

  /// Pseudonym at order time for ops demand list (P15).
  late String stallPseudonym;

  late double kg;

  /// Key from QualityPresets.
  late String qualityPresetKey;

  late DateTime neededBy;

  @enumerated
  @Index()
  late OrderStatus status;

  /// Delivery pin snapshot (immutable after create).
  late double pinLat;
  late double pinLng;
  String? pinAddressLabel;

  /// Link to recurring series when this order was generated from one.
  @Index()
  String? seriesRemoteId;

  late DateTime createdAt;
  late DateTime updatedAt;
  DateTime? cancelledAt;

  bool get isPending => status == OrderStatus.pending;
  bool get canCancel => status == OrderStatus.pending;
}
