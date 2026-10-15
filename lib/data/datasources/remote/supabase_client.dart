import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseClientWrapper {
  final SupabaseClient _client;

  SupabaseClientWrapper(this._client);

  SupabaseClient get client => _client;

  // Auth
  GoTrueClient get auth => _client.auth;

  // Database
  PostgrestClient get database => _client.client;

  // Realtime
  RealtimeClient get realtime => _client.realtime;

  // Storage
  StorageClient get storage => _client.storage;

  // Functions
  FunctionsClient get functions => _client.functions;
}
