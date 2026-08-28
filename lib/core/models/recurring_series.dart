import 'package:isar/isar.dart';

import 'enums.dart';

part 'recurring_series.g.dart';

/// Recurring order template (hourly / daily / every N days) — P18 / B14.
@Collection(accessor: 'recurringSeries')
class RecurringSeries {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String remoteId;

  @Index()
  late String stallRemoteId;

  @enumerated
  late RecurrenceCadence cadence;

  /// Required when [cadence] is [RecurrenceCadence.customNDays].
  int? everyNDays;

  late double kg;
  late String qualityPresetKey;

  @enumerated
  @Index()
  late SeriesStatus status;

  /// Next needed-by to materialize when online / scheduler runs.
  DateTime? nextNeededBy;

  late DateTime createdAt;
  late DateTime updatedAt;
}
