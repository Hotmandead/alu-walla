import 'package:isar/isar.dart';

part 'user_account.g.dart';

enum UserRole { admin, distributor, stall }

enum UserStatus { active, blocked }

@collection
class UserAccount {
  Id id = Isar.autoIncrement;

  late String name;

  @Index(unique: true)
  late String phone; // Using phone number as the unique login ID

  @enumerated
  late UserRole role;

  @enumerated
  late UserStatus status;

  String? assignedStallId; // Optional: Only used if the role is 'stall'
}
