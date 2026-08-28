import 'package:isar/isar.dart';

import 'enums.dart';

part 'user_profile.g.dart';

/// Local cache of provider / stall account (Supabase Auth + profiles SoR).
///
/// Stall current delivery pin lives here (stall-owned). Orders snapshot pin
/// at confirm time — see [StallOrder].
@Collection(accessor: 'userProfiles')
class UserProfile {
  Id id = Isar.autoIncrement;

  /// Supabase auth uid / profiles.id. Client may set a provisional id offline.
  @Index(unique: true, replace: true)
  late String remoteId;

  @enumerated
  late AppRole role;

  @enumerated
  late AccountStatus status;

  @enumerated
  late OAuthProvider oauthProvider;

  /// IdP subject / sub claim.
  late String oauthSubject;

  String? email;

  /// Real name — hide in primary ops UI for stalls (pseudonym instead).
  String? displayName;

  /// Stall ops code (e.g. `42` → UI "Stall #42"). Null for provider.
  @Index()
  String? stallPseudonym;

  /// Current delivery pin (stall-owned). Null until stall sets it.
  double? pinLat;
  double? pinLng;
  String? pinAddressLabel;

  late DateTime createdAt;
  late DateTime updatedAt;

  bool get hasDeliveryPin => pinLat != null && pinLng != null;
}
