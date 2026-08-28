import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:alu_walla/core/constants/supabase_config.dart';
import 'package:alu_walla/core/models/enums.dart';

/// Thin Supabase Auth wrapper for Google / Facebook OAuth (no password).
///
/// Real [signInWithOAuth] calls are structured here. While
/// [SupabaseConfig.isPlaceholder] is true, sign-in throws a clear config error
/// instead of inventing a session.
class AuthService {
  AuthService({supabase.SupabaseClient? client})
      : _client = client ?? _tryClient();

  final supabase.SupabaseClient? _client;

  static supabase.SupabaseClient? _tryClient() {
    try {
      return supabase.Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  supabase.SupabaseClient get client {
    final c = _client;
    if (c == null) {
      throw StateError('Supabase is not initialized.');
    }
    return c;
  }

  bool get isReady => _client != null;

  supabase.Session? get currentSession {
    try {
      return _client?.auth.currentSession;
    } catch (_) {
      return null;
    }
  }

  supabase.User? get currentUser => currentSession?.user;

  Stream<supabase.AuthState> get onAuthStateChange {
    final c = _client;
    if (c == null) return const Stream.empty();
    return c.auth.onAuthStateChange;
  }

  /// Launch Google OAuth via Supabase. Observe [onAuthStateChange] for result.
  Future<void> signInWithGoogle() =>
      _signInWithIdp(OAuthProvider.google, supabase.OAuthProvider.google);

  /// Launch Facebook OAuth via Supabase. Observe [onAuthStateChange] for result.
  Future<void> signInWithFacebook() =>
      _signInWithIdp(OAuthProvider.facebook, supabase.OAuthProvider.facebook);

  Future<void> _signInWithIdp(
    OAuthProvider appProvider,
    supabase.OAuthProvider supabaseProvider,
  ) async {
    if (SupabaseConfig.isPlaceholder) {
      throw AuthConfigException(
        'Supabase is not configured yet. Replace YOUR_SUPABASE_URL / '
        'YOUR_SUPABASE_ANON_KEY, enable $appProvider in the dashboard, '
        'then retry.',
      );
    }
    if (!isReady) {
      throw StateError('Supabase is not initialized.');
    }

    final launched = await client.auth.signInWithOAuth(
      supabaseProvider,
      // Platform deep-link / redirect URI — configure in Supabase + app scheme.
      redirectTo: null,
      authScreenLaunchMode: supabase.LaunchMode.externalApplication,
    );
    if (!launched) {
      throw AuthCancelledException('Could not open $appProvider sign-in.');
    }
  }

  Future<void> signOut() async {
    if (!isReady) return;
    await client.auth.signOut();
  }

  /// Map Supabase identity provider string → app [OAuthProvider].
  static OAuthProvider? mapProvider(String? raw) {
    switch (raw?.toLowerCase()) {
      case 'google':
        return OAuthProvider.google;
      case 'facebook':
        return OAuthProvider.facebook;
      default:
        return null;
    }
  }

  /// Best-effort IdP from the signed-in [supabase.User].
  static OAuthProvider resolveOAuthProvider(supabase.User user) {
    final identities = user.identities;
    if (identities != null) {
      for (final id in identities) {
        final mapped = mapProvider(id.provider);
        if (mapped != null) return mapped;
      }
    }
    final meta = user.appMetadata['provider'];
    final fromMeta = mapProvider(meta is String ? meta : null);
    if (fromMeta != null) return fromMeta;
    // Fallback — still persist a provider enum (schema requires one).
    return OAuthProvider.google;
  }

  static String resolveOAuthSubject(supabase.User user) {
    final identities = user.identities;
    if (identities != null && identities.isNotEmpty) {
      final id = identities.first.id;
      if (id.isNotEmpty) return id;
    }
    return user.id;
  }
}

/// Thrown when OAuth cannot run because config placeholders remain.
class AuthConfigException implements Exception {
  AuthConfigException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// User dismissed / browser failed to open.
class AuthCancelledException implements Exception {
  AuthCancelledException(this.message);
  final String message;

  @override
  String toString() => message;
}
