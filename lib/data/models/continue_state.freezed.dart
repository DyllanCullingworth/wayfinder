// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'continue_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContinueState {

 ContinueStateType get type; String get title; String get subtitle; String? get route; Teaching? get teaching; JourneyProgress? get journeyProgress;
/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContinueStateCopyWith<ContinueState> get copyWith => _$ContinueStateCopyWithImpl<ContinueState>(this as ContinueState, _$identity);

  /// Serializes this ContinueState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContinueState&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.route, route) || other.route == route)&&(identical(other.teaching, teaching) || other.teaching == teaching)&&(identical(other.journeyProgress, journeyProgress) || other.journeyProgress == journeyProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,title,subtitle,route,teaching,journeyProgress);

@override
String toString() {
  return 'ContinueState(type: $type, title: $title, subtitle: $subtitle, route: $route, teaching: $teaching, journeyProgress: $journeyProgress)';
}


}

/// @nodoc
abstract mixin class $ContinueStateCopyWith<$Res>  {
  factory $ContinueStateCopyWith(ContinueState value, $Res Function(ContinueState) _then) = _$ContinueStateCopyWithImpl;
@useResult
$Res call({
 ContinueStateType type, String title, String subtitle, String? route, Teaching? teaching, JourneyProgress? journeyProgress
});


$TeachingCopyWith<$Res>? get teaching;$JourneyProgressCopyWith<$Res>? get journeyProgress;

}
/// @nodoc
class _$ContinueStateCopyWithImpl<$Res>
    implements $ContinueStateCopyWith<$Res> {
  _$ContinueStateCopyWithImpl(this._self, this._then);

  final ContinueState _self;
  final $Res Function(ContinueState) _then;

/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? title = null,Object? subtitle = null,Object? route = freezed,Object? teaching = freezed,Object? journeyProgress = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ContinueStateType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,journeyProgress: freezed == journeyProgress ? _self.journeyProgress : journeyProgress // ignore: cast_nullable_to_non_nullable
as JourneyProgress?,
  ));
}
/// Create a copy of ContinueState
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
}/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JourneyProgressCopyWith<$Res>? get journeyProgress {
    if (_self.journeyProgress == null) {
    return null;
  }

  return $JourneyProgressCopyWith<$Res>(_self.journeyProgress!, (value) {
    return _then(_self.copyWith(journeyProgress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContinueState].
extension ContinueStatePatterns on ContinueState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContinueState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContinueState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContinueState value)  $default,){
final _that = this;
switch (_that) {
case _ContinueState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContinueState value)?  $default,){
final _that = this;
switch (_that) {
case _ContinueState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ContinueStateType type,  String title,  String subtitle,  String? route,  Teaching? teaching,  JourneyProgress? journeyProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContinueState() when $default != null:
return $default(_that.type,_that.title,_that.subtitle,_that.route,_that.teaching,_that.journeyProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ContinueStateType type,  String title,  String subtitle,  String? route,  Teaching? teaching,  JourneyProgress? journeyProgress)  $default,) {final _that = this;
switch (_that) {
case _ContinueState():
return $default(_that.type,_that.title,_that.subtitle,_that.route,_that.teaching,_that.journeyProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ContinueStateType type,  String title,  String subtitle,  String? route,  Teaching? teaching,  JourneyProgress? journeyProgress)?  $default,) {final _that = this;
switch (_that) {
case _ContinueState() when $default != null:
return $default(_that.type,_that.title,_that.subtitle,_that.route,_that.teaching,_that.journeyProgress);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ContinueState implements ContinueState {
  const _ContinueState({required this.type, required this.title, required this.subtitle, this.route, this.teaching, this.journeyProgress});
  factory _ContinueState.fromJson(Map<String, dynamic> json) => _$ContinueStateFromJson(json);

@override final  ContinueStateType type;
@override final  String title;
@override final  String subtitle;
@override final  String? route;
@override final  Teaching? teaching;
@override final  JourneyProgress? journeyProgress;

/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContinueStateCopyWith<_ContinueState> get copyWith => __$ContinueStateCopyWithImpl<_ContinueState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContinueStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContinueState&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.route, route) || other.route == route)&&(identical(other.teaching, teaching) || other.teaching == teaching)&&(identical(other.journeyProgress, journeyProgress) || other.journeyProgress == journeyProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,title,subtitle,route,teaching,journeyProgress);

@override
String toString() {
  return 'ContinueState(type: $type, title: $title, subtitle: $subtitle, route: $route, teaching: $teaching, journeyProgress: $journeyProgress)';
}


}

/// @nodoc
abstract mixin class _$ContinueStateCopyWith<$Res> implements $ContinueStateCopyWith<$Res> {
  factory _$ContinueStateCopyWith(_ContinueState value, $Res Function(_ContinueState) _then) = __$ContinueStateCopyWithImpl;
@override @useResult
$Res call({
 ContinueStateType type, String title, String subtitle, String? route, Teaching? teaching, JourneyProgress? journeyProgress
});


@override $TeachingCopyWith<$Res>? get teaching;@override $JourneyProgressCopyWith<$Res>? get journeyProgress;

}
/// @nodoc
class __$ContinueStateCopyWithImpl<$Res>
    implements _$ContinueStateCopyWith<$Res> {
  __$ContinueStateCopyWithImpl(this._self, this._then);

  final _ContinueState _self;
  final $Res Function(_ContinueState) _then;

/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? title = null,Object? subtitle = null,Object? route = freezed,Object? teaching = freezed,Object? journeyProgress = freezed,}) {
  return _then(_ContinueState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ContinueStateType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,journeyProgress: freezed == journeyProgress ? _self.journeyProgress : journeyProgress // ignore: cast_nullable_to_non_nullable
as JourneyProgress?,
  ));
}

/// Create a copy of ContinueState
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
}/// Create a copy of ContinueState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JourneyProgressCopyWith<$Res>? get journeyProgress {
    if (_self.journeyProgress == null) {
    return null;
  }

  return $JourneyProgressCopyWith<$Res>(_self.journeyProgress!, (value) {
    return _then(_self.copyWith(journeyProgress: value));
  });
}
}

// dart format on
