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

  bool isActive = true;
}
