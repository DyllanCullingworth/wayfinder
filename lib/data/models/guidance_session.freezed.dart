// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guidance_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuidanceSession {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'selected_mood') String get selectedMood;@JsonKey(name: 'selected_tone') String? get selectedTone;@JsonKey(name: 'selected_depth') PreferredDepth? get selectedDepth;@JsonKey(name: 'returned_teaching_id') String? get returnedTeachingId;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of GuidanceSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuidanceSessionCopyWith<GuidanceSession> get copyWith => _$GuidanceSessionCopyWithImpl<GuidanceSession>(this as GuidanceSession, _$identity);

  /// Serializes this GuidanceSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuidanceSession&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.selectedMood, selectedMood) || other.selectedMood == selectedMood)&&(identical(other.selectedTone, selectedTone) || other.selectedTone == selectedTone)&&(identical(other.selectedDepth, selectedDepth) || other.selectedDepth == selectedDepth)&&(identical(other.returnedTeachingId, returnedTeachingId) || other.returnedTeachingId == returnedTeachingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,selectedMood,selectedTone,selectedDepth,returnedTeachingId,createdAt);

@override
String toString() {
  return 'GuidanceSession(id: $id, userId: $userId, selectedMood: $selectedMood, selectedTone: $selectedTone, selectedDepth: $selectedDepth, returnedTeachingId: $returnedTeachingId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $GuidanceSessionCopyWith<$Res>  {
  factory $GuidanceSessionCopyWith(GuidanceSession value, $Res Function(GuidanceSession) _then) = _$GuidanceSessionCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'selected_mood') String selectedMood,@JsonKey(name: 'selected_tone') String? selectedTone,@JsonKey(name: 'selected_depth') PreferredDepth? selectedDepth,@JsonKey(name: 'returned_teaching_id') String? returnedTeachingId,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$GuidanceSessionCopyWithImpl<$Res>
    implements $GuidanceSessionCopyWith<$Res> {
  _$GuidanceSessionCopyWithImpl(this._self, this._then);

  final GuidanceSession _self;
  final $Res Function(GuidanceSession) _then;

/// Create a copy of GuidanceSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? selectedMood = null,Object? selectedTone = freezed,Object? selectedDepth = freezed,Object? returnedTeachingId = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,selectedMood: null == selectedMood ? _self.selectedMood : selectedMood // ignore: cast_nullable_to_non_nullable
as String,selectedTone: freezed == selectedTone ? _self.selectedTone : selectedTone // ignore: cast_nullable_to_non_nullable
as String?,selectedDepth: freezed == selectedDepth ? _self.selectedDepth : selectedDepth // ignore: cast_nullable_to_non_nullable
as PreferredDepth?,returnedTeachingId: freezed == returnedTeachingId ? _self.returnedTeachingId : returnedTeachingId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuidanceSession].
extension GuidanceSessionPatterns on GuidanceSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuidanceSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuidanceSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuidanceSession value)  $default,){
final _that = this;
switch (_that) {
case _GuidanceSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuidanceSession value)?  $default,){
final _that = this;
switch (_that) {
case _GuidanceSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'selected_mood')  String selectedMood, @JsonKey(name: 'selected_tone')  String? selectedTone, @JsonKey(name: 'selected_depth')  PreferredDepth? selectedDepth, @JsonKey(name: 'returned_teaching_id')  String? returnedTeachingId, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuidanceSession() when $default != null:
return $default(_that.id,_that.userId,_that.selectedMood,_that.selectedTone,_that.selectedDepth,_that.returnedTeachingId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'selected_mood')  String selectedMood, @JsonKey(name: 'selected_tone')  String? selectedTone, @JsonKey(name: 'selected_depth')  PreferredDepth? selectedDepth, @JsonKey(name: 'returned_teaching_id')  String? returnedTeachingId, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _GuidanceSession():
return $default(_that.id,_that.userId,_that.selectedMood,_that.selectedTone,_that.selectedDepth,_that.returnedTeachingId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'selected_mood')  String selectedMood, @JsonKey(name: 'selected_tone')  String? selectedTone, @JsonKey(name: 'selected_depth')  PreferredDepth? selectedDepth, @JsonKey(name: 'returned_teaching_id')  String? returnedTeachingId, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _GuidanceSession() when $default != null:
return $default(_that.id,_that.userId,_that.selectedMood,_that.selectedTone,_that.selectedDepth,_that.returnedTeachingId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuidanceSession implements GuidanceSession {
  const _GuidanceSession({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'selected_mood') required this.selectedMood, @JsonKey(name: 'selected_tone') this.selectedTone, @JsonKey(name: 'selected_depth') this.selectedDepth, @JsonKey(name: 'returned_teaching_id') this.returnedTeachingId, @JsonKey(name: 'created_at') this.createdAt});
  factory _GuidanceSession.fromJson(Map<String, dynamic> json) => _$GuidanceSessionFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'selected_mood') final  String selectedMood;
@override@JsonKey(name: 'selected_tone') final  String? selectedTone;
@override@JsonKey(name: 'selected_depth') final  PreferredDepth? selectedDepth;
@override@JsonKey(name: 'returned_teaching_id') final  String? returnedTeachingId;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of GuidanceSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuidanceSessionCopyWith<_GuidanceSession> get copyWith => __$GuidanceSessionCopyWithImpl<_GuidanceSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuidanceSessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuidanceSession&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.selectedMood, selectedMood) || other.selectedMood == selectedMood)&&(identical(other.selectedTone, selectedTone) || other.selectedTone == selectedTone)&&(identical(other.selectedDepth, selectedDepth) || other.selectedDepth == selectedDepth)&&(identical(other.returnedTeachingId, returnedTeachingId) || other.returnedTeachingId == returnedTeachingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,selectedMood,selectedTone,selectedDepth,returnedTeachingId,createdAt);

@override
String toString() {
  return 'GuidanceSession(id: $id, userId: $userId, selectedMood: $selectedMood, selectedTone: $selectedTone, selectedDepth: $selectedDepth, returnedTeachingId: $returnedTeachingId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$GuidanceSessionCopyWith<$Res> implements $GuidanceSessionCopyWith<$Res> {
  factory _$GuidanceSessionCopyWith(_GuidanceSession value, $Res Function(_GuidanceSession) _then) = __$GuidanceSessionCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'selected_mood') String selectedMood,@JsonKey(name: 'selected_tone') String? selectedTone,@JsonKey(name: 'selected_depth') PreferredDepth? selectedDepth,@JsonKey(name: 'returned_teaching_id') String? returnedTeachingId,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$GuidanceSessionCopyWithImpl<$Res>
    implements _$GuidanceSessionCopyWith<$Res> {
  __$GuidanceSessionCopyWithImpl(this._self, this._then);

  final _GuidanceSession _self;
  final $Res Function(_GuidanceSession) _then;

/// Create a copy of GuidanceSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? selectedMood = null,Object? selectedTone = freezed,Object? selectedDepth = freezed,Object? returnedTeachingId = freezed,Object? createdAt = freezed,}) {
  return _then(_GuidanceSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,selectedMood: null == selectedMood ? _self.selectedMood : selectedMood // ignore: cast_nullable_to_non_nullable
as String,selectedTone: freezed == selectedTone ? _self.selectedTone : selectedTone // ignore: cast_nullable_to_non_nullable
as String?,selectedDepth: freezed == selectedDepth ? _self.selectedDepth : selectedDepth // ignore: cast_nullable_to_non_nullable
as PreferredDepth?,returnedTeachingId: freezed == returnedTeachingId ? _self.returnedTeachingId : returnedTeachingId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
