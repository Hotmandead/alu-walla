import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:alu_walla/core/models/enums.dart';
import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';
import 'package:alu_walla/features/provider_home/provider_home_screen.dart';
import 'package:alu_walla/features/stall_home/stall_home_screen.dart';

import 'auth_profile_resolver.dart';
import 'auth_service.dart';
import 'blocked_access_screen.dart';
import 'login_screen.dart';

/// Single entry for session restore + role routing after J0 OAuth.
///
/// Point [MaterialApp.home] here from `main.dart`.
class AuthGate extends StatefulWidget {
  const AuthGate({
    super.key,
    this.profileRepository,
    this.authService,
  });

  /// Required for real session resolve. Null is OK for unsigned preview / tests.
  final UserProfileRepository? profileRepository;

  final AuthService? authService;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

enum _GatePhase { boot, unsigned, resolving, ready, blocked }

class _AuthGateState extends State<AuthGate> {
  late final AuthService _auth =
      widget.authService ?? AuthService();
  StreamSubscription<supabase.AuthState>? _sub;

  _GatePhase _phase = _GatePhase.boot;
  UserProfile? _profile;
  String? _bannerError;

  @override
  void initState() {
    super.initState();
    _sub = _auth.onAuthStateChange.listen(_onAuthState);
    unawaited(_restore());
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _restore() async {
    final session = _auth.currentSession;
    if (session == null) {
      if (mounted) {
        setState(() {
          _phase = _GatePhase.unsigned;
          _profile = null;
        });
      }
      return;
    }
    await _resolveUser(session.user);
  }

  void _onAuthState(supabase.AuthState state) {
    final session = state.session;
    if (session == null) {
      if (mounted) {
        setState(() {
          _phase = _GatePhase.unsigned;
          _profile = null;
        });
      }
      return;
    }
    unawaited(_resolveUser(session.user));
  }

  Future<void> _resolveUser(supabase.User user) async {
    final repo = widget.profileRepository;
    if (repo == null) {
      if (mounted) {
        setState(() {
          _phase = _GatePhase.unsigned;
          _bannerError =
              'Profile repository unavailable. Restart the app after setup.';
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _phase = _GatePhase.resolving;
        _bannerError = null;
      });
    }

    final resolver = AuthProfileResolver(
      profiles: repo,
      authService: _auth,
    );
    final result = await resolver.resolve(user);

    if (!mounted) return;

    switch (result) {
      case AuthResolveReady(:final profile):
        setState(() {
          _profile = profile;
          _phase = _GatePhase.ready;
        });
      case AuthResolveBlocked(:final profile):
        setState(() {
          _profile = profile;
          _phase = _GatePhase.blocked;
        });
      case AuthResolveFailed(:final message):
        await _auth.signOut();
        setState(() {
          _profile = null;
          _phase = _GatePhase.unsigned;
          _bannerError = message;
        });
    }
  }

  Future<void> _signOut({String? banner}) async {
    await _auth.signOut();
    if (!mounted) return;
    setState(() {
      _phase = _GatePhase.unsigned;
      _profile = null;
      _bannerError = banner;
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_phase) {
      case _GatePhase.boot:
      case _GatePhase.resolving:
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      case _GatePhase.unsigned:
        return LoginScreen(
          authService: _auth,
          errorMessage: _bannerError,
        );
      case _GatePhase.blocked:
        return BlockedAccessScreen(
          onSignOut: () => unawaited(
            _signOut(banner: 'This account is blocked.'),
          ),
        );
      case _GatePhase.ready:
        final profile = _profile!;
        if (profile.role == AppRole.provider) {
          return ProviderHomeScreen(
            profile: profile,
            onSignOut: () => unawaited(_signOut()),
          );
        }
        return StallHomeScreen(
          profile: profile,
          onSignOut: () => unawaited(_signOut()),
        );
    }
  }
}
