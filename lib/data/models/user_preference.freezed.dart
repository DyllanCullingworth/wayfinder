// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preference.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPreference {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'preferred_tone') String? get preferredTone;@JsonKey(name: 'preferred_depth') PreferredDepth? get preferredDepth;@JsonKey(name: 'favorite_traditions') List<String> get favoriteTraditions;@JsonKey(name: 'favorite_themes') List<String> get favoriteThemes;@JsonKey(name: 'favorite_moods') List<String> get favoriteMoods;@JsonKey(name: 'onboarding_complete') bool get onboardingComplete;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of UserPreference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPreferenceCopyWith<UserPreference> get copyWith => _$UserPreferenceCopyWithImpl<UserPreference>(this as UserPreference, _$identity);

  /// Serializes this UserPreference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPreference&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.preferredTone, preferredTone) || other.preferredTone == preferredTone)&&(identical(other.preferredDepth, preferredDepth) || other.preferredDepth == preferredDepth)&&const DeepCollectionEquality().equals(other.favoriteTraditions, favoriteTraditions)&&const DeepCollectionEquality().equals(other.favoriteThemes, favoriteThemes)&&const DeepCollectionEquality().equals(other.favoriteMoods, favoriteMoods)&&(identical(other.onboardingComplete, onboardingComplete) || other.onboardingComplete == onboardingComplete)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,preferredTone,preferredDepth,const DeepCollectionEquality().hash(favoriteTraditions),const DeepCollectionEquality().hash(favoriteThemes),const DeepCollectionEquality().hash(favoriteMoods),onboardingComplete,createdAt,updatedAt);

@override
String toString() {
  return 'UserPreference(id: $id, userId: $userId, preferredTone: $preferredTone, preferredDepth: $preferredDepth, favoriteTraditions: $favoriteTraditions, favoriteThemes: $favoriteThemes, favoriteMoods: $favoriteMoods, onboardingComplete: $onboardingComplete, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserPreferenceCopyWith<$Res>  {
  factory $UserPreferenceCopyWith(UserPreference value, $Res Function(UserPreference) _then) = _$UserPreferenceCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'preferred_tone') String? preferredTone,@JsonKey(name: 'preferred_depth') PreferredDepth? preferredDepth,@JsonKey(name: 'favorite_traditions') List<String> favoriteTraditions,@JsonKey(name: 'favorite_themes') List<String> favoriteThemes,@JsonKey(name: 'favorite_moods') List<String> favoriteMoods,@JsonKey(name: 'onboarding_complete') bool onboardingComplete,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$UserPreferenceCopyWithImpl<$Res>
    implements $UserPreferenceCopyWith<$Res> {
  _$UserPreferenceCopyWithImpl(this._self, this._then);

  final UserPreference _self;
  final $Res Function(UserPreference) _then;

/// Create a copy of UserPreference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? preferredTone = freezed,Object? preferredDepth = freezed,Object? favoriteTraditions = null,Object? favoriteThemes = null,Object? favoriteMoods = null,Object? onboardingComplete = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,preferredTone: freezed == preferredTone ? _self.preferredTone : preferredTone // ignore: cast_nullable_to_non_nullable
as String?,preferredDepth: freezed == preferredDepth ? _self.preferredDepth : preferredDepth // ignore: cast_nullable_to_non_nullable
as PreferredDepth?,favoriteTraditions: null == favoriteTraditions ? _self.favoriteTraditions : favoriteTraditions // ignore: cast_nullable_to_non_nullable
as List<String>,favoriteThemes: null == favoriteThemes ? _self.favoriteThemes : favoriteThemes // ignore: cast_nullable_to_non_nullable
as List<String>,favoriteMoods: null == favoriteMoods ? _self.favoriteMoods : favoriteMoods // ignore: cast_nullable_to_non_nullable
as List<String>,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPreference].
extension UserPreferencePatterns on UserPreference {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPreference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPreference() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPreference value)  $default,){
final _that = this;
switch (_that) {
case _UserPreference():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPreference value)?  $default,){
final _that = this;
switch (_that) {
case _UserPreference() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'preferred_tone')  String? preferredTone, @JsonKey(name: 'preferred_depth')  PreferredDepth? preferredDepth, @JsonKey(name: 'favorite_traditions')  List<String> favoriteTraditions, @JsonKey(name: 'favorite_themes')  List<String> favoriteThemes, @JsonKey(name: 'favorite_moods')  List<String> favoriteMoods, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPreference() when $default != null:
return $default(_that.id,_that.userId,_that.preferredTone,_that.preferredDepth,_that.favoriteTraditions,_that.favoriteThemes,_that.favoriteMoods,_that.onboardingComplete,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'preferred_tone')  String? preferredTone, @JsonKey(name: 'preferred_depth')  PreferredDepth? preferredDepth, @JsonKey(name: 'favorite_traditions')  List<String> favoriteTraditions, @JsonKey(name: 'favorite_themes')  List<String> favoriteThemes, @JsonKey(name: 'favorite_moods')  List<String> favoriteMoods, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserPreference():
return $default(_that.id,_that.userId,_that.preferredTone,_that.preferredDepth,_that.favoriteTraditions,_that.favoriteThemes,_that.favoriteMoods,_that.onboardingComplete,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'preferred_tone')  String? preferredTone, @JsonKey(name: 'preferred_depth')  PreferredDepth? preferredDepth, @JsonKey(name: 'favorite_traditions')  List<String> favoriteTraditions, @JsonKey(name: 'favorite_themes')  List<String> favoriteThemes, @JsonKey(name: 'favorite_moods')  List<String> favoriteMoods, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserPreference() when $default != null:
return $default(_that.id,_that.userId,_that.preferredTone,_that.preferredDepth,_that.favoriteTraditions,_that.favoriteThemes,_that.favoriteMoods,_that.onboardingComplete,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPreference implements UserPreference {
  const _UserPreference({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'preferred_tone') this.preferredTone, @JsonKey(name: 'preferred_depth') this.preferredDepth, @JsonKey(name: 'favorite_traditions') final  List<String> favoriteTraditions = const <String>[], @JsonKey(name: 'favorite_themes') final  List<String> favoriteThemes = const <String>[], @JsonKey(name: 'favorite_moods') final  List<String> favoriteMoods = const <String>[], @JsonKey(name: 'onboarding_complete') this.onboardingComplete = false, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _favoriteTraditions = favoriteTraditions,_favoriteThemes = favoriteThemes,_favoriteMoods = favoriteMoods;
  factory _UserPreference.fromJson(Map<String, dynamic> json) => _$UserPreferenceFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'preferred_tone') final  String? preferredTone;
@override@JsonKey(name: 'preferred_depth') final  PreferredDepth? preferredDepth;
 final  List<String> _favoriteTraditions;
@override@JsonKey(name: 'favorite_traditions') List<String> get favoriteTraditions {
  if (_favoriteTraditions is EqualUnmodifiableListView) return _favoriteTraditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favoriteTraditions);
}

 final  List<String> _favoriteThemes;
@override@JsonKey(name: 'favorite_themes') List<String> get favoriteThemes {
  if (_favoriteThemes is EqualUnmodifiableListView) return _favoriteThemes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favoriteThemes);
}

 final  List<String> _favoriteMoods;
@override@JsonKey(name: 'favorite_moods') List<String> get favoriteMoods {
  if (_favoriteMoods is EqualUnmodifiableListView) return _favoriteMoods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favoriteMoods);
}

@override@JsonKey(name: 'onboarding_complete') final  bool onboardingComplete;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of UserPreference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPreferenceCopyWith<_UserPreference> get copyWith => __$UserPreferenceCopyWithImpl<_UserPreference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPreferenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPreference&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.preferredTone, preferredTone) || other.preferredTone == preferredTone)&&(identical(other.preferredDepth, preferredDepth) || other.preferredDepth == preferredDepth)&&const DeepCollectionEquality().equals(other._favoriteTraditions, _favoriteTraditions)&&const DeepCollectionEquality().equals(other._favoriteThemes, _favoriteThemes)&&const DeepCollectionEquality().equals(other._favoriteMoods, _favoriteMoods)&&(identical(other.onboardingComplete, onboardingComplete) || other.onboardingComplete == onboardingComplete)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,preferredTone,preferredDepth,const DeepCollectionEquality().hash(_favoriteTraditions),const DeepCollectionEquality().hash(_favoriteThemes),const DeepCollectionEquality().hash(_favoriteMoods),onboardingComplete,createdAt,updatedAt);

@override
String toString() {
  return 'UserPreference(id: $id, userId: $userId, preferredTone: $preferredTone, preferredDepth: $preferredDepth, favoriteTraditions: $favoriteTraditions, favoriteThemes: $favoriteThemes, favoriteMoods: $favoriteMoods, onboardingComplete: $onboardingComplete, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserPreferenceCopyWith<$Res> implements $UserPreferenceCopyWith<$Res> {
  factory _$UserPreferenceCopyWith(_UserPreference value, $Res Function(_UserPreference) _then) = __$UserPreferenceCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'preferred_tone') String? preferredTone,@JsonKey(name: 'preferred_depth') PreferredDepth? preferredDepth,@JsonKey(name: 'favorite_traditions') List<String> favoriteTraditions,@JsonKey(name: 'favorite_themes') List<String> favoriteThemes,@JsonKey(name: 'favorite_moods') List<String> favoriteMoods,@JsonKey(name: 'onboarding_complete') bool onboardingComplete,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$UserPreferenceCopyWithImpl<$Res>
    implements _$UserPreferenceCopyWith<$Res> {
  __$UserPreferenceCopyWithImpl(this._self, this._then);

  final _UserPreference _self;
  final $Res Function(_UserPreference) _then;

/// Create a copy of UserPreference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? preferredTone = freezed,Object? preferredDepth = freezed,Object? favoriteTraditions = null,Object? favoriteThemes = null,Object? favoriteMoods = null,Object? onboardingComplete = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_UserPreference(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,preferredTone: freezed == preferredTone ? _self.preferredTone : preferredTone // ignore: cast_nullable_to_non_nullable
as String?,preferredDepth: freezed == preferredDepth ? _self.preferredDepth : preferredDepth // ignore: cast_nullable_to_non_nullable
as PreferredDepth?,favoriteTraditions: null == favoriteTraditions ? _self._favoriteTraditions : favoriteTraditions // ignore: cast_nullable_to_non_nullable
as List<String>,favoriteThemes: null == favoriteThemes ? _self._favoriteThemes : favoriteThemes // ignore: cast_nullable_to_non_nullable
as List<String>,favoriteMoods: null == favoriteMoods ? _self._favoriteMoods : favoriteMoods // ignore: cast_nullable_to_non_nullable
as List<String>,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
