/// Supabase placeholders — replace locally; never commit real secrets.
abstract final class SupabaseConfig {
  static const url = 'YOUR_SUPABASE_URL';
  static const anonKey = 'YOUR_SUPABASE_ANON_KEY';

  /// True when placeholders are still in place (remote push/pull stays stubbed).
  static bool get isPlaceholder =>
      url == 'YOUR_SUPABASE_URL' || anonKey == 'YOUR_SUPABASE_ANON_KEY';
}
