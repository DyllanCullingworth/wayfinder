import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../models/user_preference.dart';

class PreferencesRepository {
  PreferencesRepository(
    this._client,
    this._cache,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;

  Future<UserPreference?> getPreferences(String userId) async {
    if (_client != null) {
      final response = await _client
          .from('user_preferences')
          .select()
          .eq('user_id', userId)
          .maybeSingle();
      if (response == null) {
        return null;
      }
      return UserPreference.fromJson(Map<String, dynamic>.from(response));
    }

    final local = await _cache.readJson('preferences:$userId');
    return local == null ? null : UserPreference.fromJson(local);
  }

  Future<UserPreference> getOrCreatePreferences(String userId) async {
    final existing = await getPreferences(userId);
    if (existing != null) {
      return existing;
    }

    if (_client != null) {
      final response = await _client
          .from('user_preferences')
          .insert({'user_id': userId})
          .select()
          .single();
      return UserPreference.fromJson(Map<String, dynamic>.from(response));
    }

    final local = UserPreference(
      id: 'preference:$userId',
      userId: userId,
    );
    await _cache.writeJson('preferences:$userId', local.toJson());
    return local;
  }

  Future<UserPreference> completeOnboarding({
    required String userId,
    required String preferredTone,
    required String preferredFocus,
    required String preferredDepth,
  }) async {
    final payload = {
      'user_id': userId,
      'preferred_tone': preferredTone,
      'preferred_depth': preferredDepth,
      'favorite_themes': _focusThemes(preferredFocus),
      'favorite_moods': _focusMoods(preferredFocus),
      'onboarding_complete': true,
    };

    if (_client != null) {
      final response = await _client
          .from('user_preferences')
          .upsert(payload, onConflict: 'user_id')
          .select()
          .single();
      return UserPreference.fromJson(Map<String, dynamic>.from(response));
    }

    final local = UserPreference.fromJson({
      'id': 'preference:$userId',
      ...payload,
    });
    await _cache.writeJson('preferences:$userId', local.toJson());
    return local;
  }

  List<String> _focusThemes(String focus) {
    switch (focus) {
      case 'clarity':
        return ['clarity', 'presence'];
      case 'peace':
        return ['stillness', 'balance'];
      case 'courage':
        return ['action', 'fear'];
      case 'grounding':
        return ['presence', 'simplicity'];
      case 'surrender':
        return ['surrender', 'trust'];
      default:
        return [focus];
    }
  }

  List<String> _focusMoods(String focus) {
    switch (focus) {
      case 'clarity':
        return ['confused', 'searching'];
      case 'peace':
        return ['overwhelmed', 'tense'];
      case 'courage':
        return ['stuck', 'anxious'];
      case 'grounding':
        return ['restless', 'disconnected'];
      case 'surrender':
        return ['overwhelmed', 'tense'];
      default:
        return const [];
    }
  }
}
