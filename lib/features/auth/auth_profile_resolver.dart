import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:alu_walla/core/constants/supabase_config.dart';
import 'package:alu_walla/core/models/enums.dart';
import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';

import 'auth_service.dart';

/// Outcome after OAuth / session restore.
sealed class AuthResolveResult {
  const AuthResolveResult();
}

class AuthResolveReady extends AuthResolveResult {
  const AuthResolveReady(this.profile);
  final UserProfile profile;
}

class AuthResolveBlocked extends AuthResolveResult {
  const AuthResolveBlocked(this.profile);
  final UserProfile profile;
}

class AuthResolveFailed extends AuthResolveResult {
  const AuthResolveFailed(this.message);
  final String message;
}

/// Resolves local (and optionally remote) [UserProfile] after Supabase Auth.
///
/// Rules (J0):
/// - Existing profile → use role as stored (Provider only if seeded/invited).
/// - No profile → Stall self-signup (never auto-create Provider).
/// - [AccountStatus.blocked] → denied.
class AuthProfileResolver {
  AuthProfileResolver({
    required this.profiles,
    AuthService? authService,
    this._client,
  }) : _auth = authService ?? AuthService();

  final UserProfileRepository profiles;
  final AuthService _auth;
  final supabase.SupabaseClient? _client;

  supabase.SupabaseClient? get _remote {
    if (SupabaseConfig.isPlaceholder) return null;
    return _client ?? (_auth.isReady ? _auth.client : null);
  }

  Future<AuthResolveResult> resolve(supabase.User user) async {
    try {
      final remoteId = user.id;
      final oauthProvider = AuthService.resolveOAuthProvider(user);
      final oauthSubject = AuthService.resolveOAuthSubject(user);

      var profile = await profiles.findByRemoteId(remoteId);
      profile ??= await _pullRemoteProfile(remoteId);

      if (profile == null) {
        // Stall self-signup — unknown OAuth never becomes Provider.
        final pseudonym = await profiles.allocateNextStallPseudonym();
        profile = await profiles.upsertProfile(
          remoteId: remoteId,
          role: AppRole.stall,
          status: AccountStatus.active,
          oauthProvider: oauthProvider,
          oauthSubject: oauthSubject,
          email: user.email,
          displayName: user.userMetadata?['full_name'] as String? ??
              user.userMetadata?['name'] as String?,
          stallPseudonym: pseudonym,
        );
      } else {
        // Refresh IdP fields on returning users without changing role/status.
        profile = await profiles.upsertProfile(
          remoteId: profile.remoteId,
          role: profile.role,
          status: profile.status,
          oauthProvider: oauthProvider,
          oauthSubject: oauthSubject,
          email: user.email ?? profile.email,
          displayName: profile.displayName ??
              user.userMetadata?['full_name'] as String? ??
              user.userMetadata?['name'] as String?,
          stallPseudonym: profile.stallPseudonym,
        );
      }

      if (profile.status == AccountStatus.blocked) {
        return AuthResolveBlocked(profile);
      }
      return AuthResolveReady(profile);
    } catch (e) {
      return AuthResolveFailed(e.toString());
    }
  }

  /// Load seeded Provider (or existing Stall) from remote SoR when online.
  Future<UserProfile?> _pullRemoteProfile(String remoteId) async {
    final client = _remote;
    if (client == null) return null;

    try {
      final row = await client
          .from('profiles')
          .select()
          .eq('id', remoteId)
          .maybeSingle();
      if (row == null) return null;

      final role = _parseRole(row['role'] as String?);
      final status = _parseStatus(row['status'] as String?);
      final oauth = AuthService.mapProvider(row['oauth_provider'] as String?) ??
          OAuthProvider.google;

      return profiles.upsertProfile(
        remoteId: remoteId,
        role: role,
        status: status,
        oauthProvider: oauth,
        oauthSubject: (row['oauth_subject'] as String?) ?? remoteId,
        email: row['email'] as String?,
        displayName: row['display_name'] as String?,
        stallPseudonym: row['stall_pseudonym'] as String?,
      );
    } catch (_) {
      // Offline / RLS / table not ready — fall through to stall self-signup.
      return null;
    }
  }

  static AppRole _parseRole(String? raw) {
    switch (raw) {
      case 'provider':
        return AppRole.provider;
      case 'stall':
      default:
        return AppRole.stall;
    }
  }

  static AccountStatus _parseStatus(String? raw) {
    switch (raw) {
      case 'blocked':
        return AccountStatus.blocked;
      case 'active':
      default:
        return AccountStatus.active;
    }
  }
}
