// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_surface.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailySurface {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'teaching_id') String get teachingId;@JsonKey(name: 'surfaced_on') DateTime get surfacedOn;@JsonKey(name: 'surface_type') SurfaceType get surfaceType;
/// Create a copy of DailySurface
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailySurfaceCopyWith<DailySurface> get copyWith => _$DailySurfaceCopyWithImpl<DailySurface>(this as DailySurface, _$identity);

  /// Serializes this DailySurface to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailySurface&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.surfacedOn, surfacedOn) || other.surfacedOn == surfacedOn)&&(identical(other.surfaceType, surfaceType) || other.surfaceType == surfaceType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,teachingId,surfacedOn,surfaceType);

@override
String toString() {
  return 'DailySurface(id: $id, userId: $userId, teachingId: $teachingId, surfacedOn: $surfacedOn, surfaceType: $surfaceType)';
}


}

/// @nodoc
abstract mixin class $DailySurfaceCopyWith<$Res>  {
  factory $DailySurfaceCopyWith(DailySurface value, $Res Function(DailySurface) _then) = _$DailySurfaceCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'surfaced_on') DateTime surfacedOn,@JsonKey(name: 'surface_type') SurfaceType surfaceType
});




}
/// @nodoc
class _$DailySurfaceCopyWithImpl<$Res>
    implements $DailySurfaceCopyWith<$Res> {
  _$DailySurfaceCopyWithImpl(this._self, this._then);

  final DailySurface _self;
  final $Res Function(DailySurface) _then;

/// Create a copy of DailySurface
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? teachingId = null,Object? surfacedOn = null,Object? surfaceType = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,surfacedOn: null == surfacedOn ? _self.surfacedOn : surfacedOn // ignore: cast_nullable_to_non_nullable
as DateTime,surfaceType: null == surfaceType ? _self.surfaceType : surfaceType // ignore: cast_nullable_to_non_nullable
as SurfaceType,
  ));
}

}


/// Adds pattern-matching-related methods to [DailySurface].
extension DailySurfacePatterns on DailySurface {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailySurface value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailySurface() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailySurface value)  $default,){
final _that = this;
switch (_that) {
case _DailySurface():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailySurface value)?  $default,){
final _that = this;
switch (_that) {
case _DailySurface() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'surfaced_on')  DateTime surfacedOn, @JsonKey(name: 'surface_type')  SurfaceType surfaceType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailySurface() when $default != null:
return $default(_that.id,_that.userId,_that.teachingId,_that.surfacedOn,_that.surfaceType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'surfaced_on')  DateTime surfacedOn, @JsonKey(name: 'surface_type')  SurfaceType surfaceType)  $default,) {final _that = this;
switch (_that) {
case _DailySurface():
return $default(_that.id,_that.userId,_that.teachingId,_that.surfacedOn,_that.surfaceType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'surfaced_on')  DateTime surfacedOn, @JsonKey(name: 'surface_type')  SurfaceType surfaceType)?  $default,) {final _that = this;
switch (_that) {
case _DailySurface() when $default != null:
return $default(_that.id,_that.userId,_that.teachingId,_that.surfacedOn,_that.surfaceType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailySurface implements DailySurface {
  const _DailySurface({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'teaching_id') required this.teachingId, @JsonKey(name: 'surfaced_on') required this.surfacedOn, @JsonKey(name: 'surface_type') required this.surfaceType});
  factory _DailySurface.fromJson(Map<String, dynamic> json) => _$DailySurfaceFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'teaching_id') final  String teachingId;
@override@JsonKey(name: 'surfaced_on') final  DateTime surfacedOn;
@override@JsonKey(name: 'surface_type') final  SurfaceType surfaceType;

/// Create a copy of DailySurface
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailySurfaceCopyWith<_DailySurface> get copyWith => __$DailySurfaceCopyWithImpl<_DailySurface>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailySurfaceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailySurface&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.surfacedOn, surfacedOn) || other.surfacedOn == surfacedOn)&&(identical(other.surfaceType, surfaceType) || other.surfaceType == surfaceType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,teachingId,surfacedOn,surfaceType);

@override
String toString() {
  return 'DailySurface(id: $id, userId: $userId, teachingId: $teachingId, surfacedOn: $surfacedOn, surfaceType: $surfaceType)';
}


}

/// @nodoc
abstract mixin class _$DailySurfaceCopyWith<$Res> implements $DailySurfaceCopyWith<$Res> {
  factory _$DailySurfaceCopyWith(_DailySurface value, $Res Function(_DailySurface) _then) = __$DailySurfaceCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'surfaced_on') DateTime surfacedOn,@JsonKey(name: 'surface_type') SurfaceType surfaceType
});




}
/// @nodoc
class __$DailySurfaceCopyWithImpl<$Res>
    implements _$DailySurfaceCopyWith<$Res> {
  __$DailySurfaceCopyWithImpl(this._self, this._then);

  final _DailySurface _self;
  final $Res Function(_DailySurface) _then;

/// Create a copy of DailySurface
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? teachingId = null,Object? surfacedOn = null,Object? surfaceType = null,}) {
  return _then(_DailySurface(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,surfacedOn: null == surfacedOn ? _self.surfacedOn : surfacedOn // ignore: cast_nullable_to_non_nullable
as DateTime,surfaceType: null == surfaceType ? _self.surfaceType : surfaceType // ignore: cast_nullable_to_non_nullable
as SurfaceType,
  ));
}


}

// dart format on
