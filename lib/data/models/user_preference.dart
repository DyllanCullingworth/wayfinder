import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'user_preference.freezed.dart';
part 'user_preference.g.dart';

@freezed
abstract class UserPreference with _$UserPreference {
  const factory UserPreference({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'preferred_tone') String? preferredTone,
    @JsonKey(name: 'preferred_depth') PreferredDepth? preferredDepth,
    @JsonKey(name: 'favorite_traditions')
    @Default(<String>[])
    List<String> favoriteTraditions,
    @JsonKey(name: 'favorite_themes') @Default(<String>[]) List<String> favoriteThemes,
    @JsonKey(name: 'favorite_moods') @Default(<String>[]) List<String> favoriteMoods,
    @JsonKey(name: 'onboarding_complete') @Default(false) bool onboardingComplete,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserPreference;

  factory UserPreference.fromJson(Map<String, dynamic> json) =>
      _$UserPreferenceFromJson(json);
}
