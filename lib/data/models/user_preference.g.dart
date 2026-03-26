// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPreference _$UserPreferenceFromJson(Map<String, dynamic> json) =>
    _UserPreference(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      preferredTone: json['preferred_tone'] as String?,
      preferredDepth: $enumDecodeNullable(
        _$PreferredDepthEnumMap,
        json['preferred_depth'],
      ),
      favoriteTraditions:
          (json['favorite_traditions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      favoriteThemes:
          (json['favorite_themes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      favoriteMoods:
          (json['favorite_moods'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      onboardingComplete: json['onboarding_complete'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$UserPreferenceToJson(_UserPreference instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'preferred_tone': instance.preferredTone,
      'preferred_depth': _$PreferredDepthEnumMap[instance.preferredDepth],
      'favorite_traditions': instance.favoriteTraditions,
      'favorite_themes': instance.favoriteThemes,
      'favorite_moods': instance.favoriteMoods,
      'onboarding_complete': instance.onboardingComplete,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$PreferredDepthEnumMap = {
  PreferredDepth.quick: 'quick',
  PreferredDepth.balanced: 'balanced',
  PreferredDepth.deep: 'deep',
};
