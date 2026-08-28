import 'package:isar/isar.dart';

import '../models/action_log.dart';
import '../models/enums.dart';
import '../models/user_profile.dart';
import '../sync/outbox_repository.dart';
import '../utils/provisional_id.dart';

/// Local Isar CRUD for accounts + stall delivery pin; enqueues sync.
///
/// Conflict: stall wins delivery pin (DECISIONS P21).
class UserProfileRepository {
  UserProfileRepository(this.isar) : _outbox = OutboxRepository(isar);

  final Isar isar;
  final OutboxRepository _outbox;

  Future<List<UserProfile>> getAll() async {
    return isar.userProfiles.where().findAll();
  }

  Future<UserProfile?> findByRemoteId(String remoteId) async {
    return isar.userProfiles
        .filter()
        .remoteIdEqualTo(remoteId)
        .findFirst();
  }

  Future<UserProfile?> findByPseudonym(String pseudonym) async {
    return isar.userProfiles
        .filter()
        .stallPseudonymEqualTo(pseudonym)
        .findFirst();
  }

  Future<UserProfile?> findProvider() async {
    return isar.userProfiles
        .filter()
        .roleEqualTo(AppRole.provider)
        .findFirst();
  }

  /// Upsert profile after OAuth / seed. Empty store → empty results (no demo seed).
  Future<UserProfile> upsertProfile({
    required String remoteId,
    required AppRole role,
    required AccountStatus status,
    required OAuthProvider oauthProvider,
    required String oauthSubject,
    String? email,
    String? displayName,
    String? stallPseudonym,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await findByRemoteId(remoteId);

    final profile = existing ?? UserProfile()
      ..remoteId = remoteId
      ..createdAt = now;

    profile
      ..role = role
      ..status = status
      ..oauthProvider = oauthProvider
      ..oauthSubject = oauthSubject
      ..email = email
      ..displayName = displayName
      ..stallPseudonym = stallPseudonym
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.userProfiles.put(profile);
      await _outbox.enqueue(
        entityType: SyncEntityType.userProfile,
        localEntityId: profile.id,
        remoteId: profile.remoteId,
        operation: existing == null ? SyncOp.create : SyncOp.update,
        payload: _payload(profile),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: remoteId,
          action: existing == null ? 'profile.create' : 'profile.update',
          entityType: 'userProfile',
          entityRemoteId: remoteId,
        ),
      );
    });

    return profile;
  }

  /// Stall-owned pin update (stall wins on sync conflict).
  Future<UserProfile> setDeliveryPin({
    required String stallRemoteId,
    required double lat,
    required double lng,
    String? addressLabel,
  }) async {
    final profile = await findByRemoteId(stallRemoteId);
    if (profile == null) {
      throw StateError('Stall profile not found: $stallRemoteId');
    }
    if (profile.role != AppRole.stall) {
      throw ArgumentError('Delivery pin is stall-owned only.');
    }

    profile
      ..pinLat = lat
      ..pinLng = lng
      ..pinAddressLabel = addressLabel
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.userProfiles.put(profile);
      await _outbox.enqueue(
        entityType: SyncEntityType.userProfile,
        localEntityId: profile.id,
        remoteId: profile.remoteId,
        operation: SyncOp.update,
        payload: _payload(profile),
      );
      await isar.actionLogs.put(
        ActionLog.create(
          actorRemoteId: stallRemoteId,
          action: 'delivery_pin.update',
          entityType: 'userProfile',
          entityRemoteId: stallRemoteId,
          detailJson: '{"lat":$lat,"lng":$lng}',
        ),
      );
    });

    return profile;
  }

  /// Allocate next stall pseudonym code (numeric string). Call on stall signup.
  Future<String> allocateNextStallPseudonym() async {
    final stalls = await isar.userProfiles
        .filter()
        .roleEqualTo(AppRole.stall)
        .findAll();
    var max = 0;
    for (final s in stalls) {
      final n = int.tryParse(s.stallPseudonym ?? '');
      if (n != null && n > max) max = n;
    }
    return '${max + 1}';
  }

  Map<String, Object?> _payload(UserProfile p) => {
        'id': p.remoteId,
        'role': p.role.name,
        'status': p.status.name,
        'oauth_provider': p.oauthProvider.name,
        'oauth_subject': p.oauthSubject,
        'email': p.email,
        'display_name': p.displayName,
        'stall_pseudonym': p.stallPseudonym,
        'pin_lat': p.pinLat,
        'pin_lng': p.pinLng,
        'pin_address_label': p.pinAddressLabel,
        'created_at': p.createdAt.toIso8601String(),
        'updated_at': p.updatedAt.toIso8601String(),
      };
}

/// Helper for FE Wave 1: provisional remote id before Auth uid is known.
String provisionalProfileId() => newProvisionalId('profile');
