// Supabase Configuration
//
// To configure Supabase:
// 1. Create a project at https://supabase.com
// 2. Go to Settings > API
// 3. Copy Project URL and anon/public key
// 4. Run the migration in supabase/migrations/001_initial_schema.sql in SQL Editor
// 5. Enable Realtime for tables: messages, reactions, playback_state, room_members
//
// For development, use --dart-define:
// flutter run --dart-define=SUPABASE_URL=https://xxx.supabase.co --dart-define=SUPABASE_ANON_KEY=xxx
//
// For production, add to android/app/src/main/AndroidManifest.xml:
// <meta-data android:name="SUPABASE_URL" android:value="https://xxx.supabase.co"/>
// <meta-data android:name="SUPABASE_ANON_KEY" android:value="xxx"/>

class SupabaseConfig {
  static String get url => const String.fromEnvironment('SUPABASE_URL');
  static String get anonKey => const String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}