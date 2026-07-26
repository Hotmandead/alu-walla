import 'package:isar/isar.dart';

part 'user_account.g.dart';

enum UserRole { admin, distributor, stall, farmer }

/// Lifecycle for login access.
/// - [active]: can use the app
/// - [blocked]: denied access
/// - [pending]: signed up, waiting for admin verification (farmers)
///
/// Keep [pending] last so existing Isar ordinals for active/blocked stay valid.
enum UserStatus { active, blocked, pending }

@collection
class UserAccount {
  Id id = Isar.autoIncrement;

  late String name;

  @Index(unique: true)
  late String phone;

  @enumerated
  late UserRole role;

  @enumerated
  late UserStatus status;

  String? assignedStallId;
}
