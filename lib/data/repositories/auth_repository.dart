import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  const AuthRepository(this._client);

  final SupabaseClient? _client;

  String? get currentUserId => _client?.auth.currentUser?.id ?? 'local-anon';

  Future<String?> ensureSignedIn() async {
    if (_client == null) {
      return 'local-anon';
    }

    final currentUser = _client.auth.currentUser;
    if (currentUser != null) {
      return currentUser.id;
    }

    final response = await _client.auth.signInAnonymously();
    return response.user?.id;
  }
}
