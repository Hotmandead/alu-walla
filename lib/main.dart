import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:alu_walla/core/constants/supabase_config.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';
import 'package:alu_walla/core/sync/app_isar.dart';
import 'package:alu_walla/core/sync/sync_engine.dart';
import 'package:alu_walla/features/auth/auth_gate.dart';

/// Global Isar handle for Wave 0 spine. Feature agents inject via constructors.
late Isar isar;

/// Offline → Supabase flush helper (stub while placeholders remain).
late SyncEngine syncEngine;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    // ignore: deprecated_member_use — Wave 0 placeholders; publishableKey when project is live
    anonKey: SupabaseConfig.anonKey,
  );

  final dir = await getApplicationDocumentsDirectory();
  isar = await openAppIsar(dir.path);
  syncEngine = SyncEngine(isar);

  // When online and config is real, FE / lifecycle can call:
  // await syncEngine.flushOutbox();
  // await syncEngine.pullRemote();

  runApp(
    AluWallaApp(
      profileRepository: UserProfileRepository(isar),
    ),
  );
}

/// Minimal SDLC shell — J0 AuthGate routes to role homes.
class AluWallaApp extends StatelessWidget {
  const AluWallaApp({super.key, this.profileRepository});

  /// Injected from [main]; optional for widget tests (unsigned login only).
  final UserProfileRepository? profileRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alu Walla',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: AuthGate(profileRepository: profileRepository),
    );
  }
}
