import 'package:alu_walla/core/models/user_account.dart';

/// In-memory session for the auth stub.
/// Replace with secure storage + Supabase Auth later.
class AppSession {
  AppSession._();

  static UserAccount? currentUser;

  static bool get isLoggedIn => currentUser != null;

  static void setUser(UserAccount user) => currentUser = user;

  static void clear() => currentUser = null;
}
