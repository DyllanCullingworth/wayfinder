// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_teaching.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedTeaching {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'teaching_id') String get teachingId;@JsonKey(name: 'created_at') DateTime? get createdAt; Teaching? get teaching;
/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedTeachingCopyWith<SavedTeaching> get copyWith => _$SavedTeachingCopyWithImpl<SavedTeaching>(this as SavedTeaching, _$identity);

  /// Serializes this SavedTeaching to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedTeaching&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,teachingId,createdAt,teaching);

@override
String toString() {
  return 'SavedTeaching(id: $id, userId: $userId, teachingId: $teachingId, createdAt: $createdAt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class $SavedTeachingCopyWith<$Res>  {
  factory $SavedTeachingCopyWith(SavedTeaching value, $Res Function(SavedTeaching) _then) = _$SavedTeachingCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'created_at') DateTime? createdAt, Teaching? teaching
});


$TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class _$SavedTeachingCopyWithImpl<$Res>
    implements $SavedTeachingCopyWith<$Res> {
  _$SavedTeachingCopyWithImpl(this._self, this._then);

  final SavedTeaching _self;
  final $Res Function(SavedTeaching) _then;

/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? teachingId = null,Object? createdAt = freezed,Object? teaching = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}
/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get teaching {
    if (_self.teaching == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.teaching!, (value) {
    return _then(_self.copyWith(teaching: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedTeaching].
extension SavedTeachingPatterns on SavedTeaching {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedTeaching value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedTeaching() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedTeaching value)  $default,){
final _that = this;
switch (_that) {
case _SavedTeaching():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedTeaching value)?  $default,){
final _that = this;
switch (_that) {
case _SavedTeaching() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedTeaching() when $default != null:
return $default(_that.id,_that.userId,_that.teachingId,_that.createdAt,_that.teaching);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)  $default,) {final _that = this;
switch (_that) {
case _SavedTeaching():
return $default(_that.id,_that.userId,_that.teachingId,_that.createdAt,_that.teaching);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)?  $default,) {final _that = this;
switch (_that) {
case _SavedTeaching() when $default != null:
return $default(_that.id,_that.userId,_that.teachingId,_that.createdAt,_that.teaching);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SavedTeaching implements SavedTeaching {
  const _SavedTeaching({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'teaching_id') required this.teachingId, @JsonKey(name: 'created_at') this.createdAt, this.teaching});
  factory _SavedTeaching.fromJson(Map<String, dynamic> json) => _$SavedTeachingFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'teaching_id') final  String teachingId;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override final  Teaching? teaching;

/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedTeachingCopyWith<_SavedTeaching> get copyWith => __$SavedTeachingCopyWithImpl<_SavedTeaching>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedTeachingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedTeaching&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,teachingId,createdAt,teaching);

@override
String toString() {
  return 'SavedTeaching(id: $id, userId: $userId, teachingId: $teachingId, createdAt: $createdAt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class _$SavedTeachingCopyWith<$Res> implements $SavedTeachingCopyWith<$Res> {
  factory _$SavedTeachingCopyWith(_SavedTeaching value, $Res Function(_SavedTeaching) _then) = __$SavedTeachingCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'created_at') DateTime? createdAt, Teaching? teaching
});


@override $TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class __$SavedTeachingCopyWithImpl<$Res>
    implements _$SavedTeachingCopyWith<$Res> {
  __$SavedTeachingCopyWithImpl(this._self, this._then);

  final _SavedTeaching _self;
  final $Res Function(_SavedTeaching) _then;

/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? teachingId = null,Object? createdAt = freezed,Object? teaching = freezed,}) {
  return _then(_SavedTeaching(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}

/// Create a copy of SavedTeaching
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get teaching {
    if (_self.teaching == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.teaching!, (value) {
    return _then(_self.copyWith(teaching: value));
  });
}
}

// dart format on
