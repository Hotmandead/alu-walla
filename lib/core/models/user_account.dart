import 'package:isar/isar.dart';

part 'user_account.g.dart';

enum UserRole { admin, distributor, stall, farmer }

/// Lifecycle for login access.
/// - [active]: can use the app
/// - [blocked]: denied access
/// - [pending]: signed up, waiting for admin verification (farmers)
/// - [archived]: soft-removed by admin; login denied until restored
///
/// Append new values only — existing Isar ordinals must stay valid.
enum UserStatus { active, blocked, pending, archived }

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
