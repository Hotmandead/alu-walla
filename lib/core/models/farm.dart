import 'package:isar/isar.dart';

part 'farm.g.dart';

/// Common crops tracked in procurement. Farms can grow one or many.
enum CropType {
  potato,
  onion,
  tomato,
  carrot,
  garlic,
  other,
}

/// Admin review state for farmer-submitted farms (and later crops/yields).
enum ApprovalStatus { pending, approved, declined }

@collection
class Farm {
  Id id = Isar.autoIncrement;

  late String name;

  /// Village, district, or GPS notes.
  String? location;

  /// Links to [UserAccount.id] where role is [UserRole.farmer].
  @Index()
  late int farmerId;

  @enumerated
  List<CropType> crops = [];

  late DateTime registeredAt;

  /// Farmer submit → pending; admin approve/decline.
  @enumerated
  @Index()
  ApprovalStatus approvalStatus = ApprovalStatus.pending;

  DateTime? reviewedAt;

  String? reviewNotes;

  /// Operational flag after approval (admin can still deactivate).
  bool isActive = true;
}
