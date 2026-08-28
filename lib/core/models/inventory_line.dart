import 'package:isar/isar.dart';

part 'inventory_line.g.dart';

/// Provider potato stock line: kg + fixed quality preset (P11 / P12).
///
/// Auto-hide when [kg] == 0 — no hard delete; retain for audit.
@Collection(accessor: 'inventoryLines')
class InventoryLine {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String remoteId;

  /// Single-provider platform — still stored for SoR clarity.
  @Index()
  late String providerRemoteId;

  /// Key from [QualityPresets] (e.g. `high`, `medium`, `type_b`).
  @Index()
  late String qualityPresetKey;

  late double kg;

  late DateTime createdAt;
  late DateTime updatedAt;

  /// Active stock list excludes zero-kg lines (P12).
  bool get isVisible => kg > 0;
}
