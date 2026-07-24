import 'package:alu_walla/features/account_governance/user_account.dart';
import 'package:alu_walla/features/admin_dashboard/action_log.dart';
import 'package:alu_walla/features/admin_dashboard/admin_dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

late Isar isar;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Supabase (Replace with your actual project URL and Anon Key)
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL',
    anonKey: 'YOUR_SUPABASE_ANON_KEY',
  );

  // 2. Initialize Isar Local Database
  final dir = await getApplicationDocumentsDirectory();
  isar = await Isar.open(
    [
      ActionLogSchema,
      UserAccountSchema,
    ], // We will add our local schemas here shortly
    directory: dir.path,
  );

  runApp(const AluWallaApp());
}

class AluWallaApp extends StatelessWidget {
  const AluWallaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alu Walla',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const AdminDashboardScreen(),
    );
  }
}
