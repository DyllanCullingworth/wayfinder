// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teaching_bundle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeachingBundle {

 Teaching get primary; Teaching? get related; Teaching? get contrast;
/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeachingBundleCopyWith<TeachingBundle> get copyWith => _$TeachingBundleCopyWithImpl<TeachingBundle>(this as TeachingBundle, _$identity);

  /// Serializes this TeachingBundle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeachingBundle&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.related, related) || other.related == related)&&(identical(other.contrast, contrast) || other.contrast == contrast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary,related,contrast);

@override
String toString() {
  return 'TeachingBundle(primary: $primary, related: $related, contrast: $contrast)';
}


}

/// @nodoc
abstract mixin class $TeachingBundleCopyWith<$Res>  {
  factory $TeachingBundleCopyWith(TeachingBundle value, $Res Function(TeachingBundle) _then) = _$TeachingBundleCopyWithImpl;
@useResult
$Res call({
 Teaching primary, Teaching? related, Teaching? contrast
});


$TeachingCopyWith<$Res> get primary;$TeachingCopyWith<$Res>? get related;$TeachingCopyWith<$Res>? get contrast;

}
/// @nodoc
class _$TeachingBundleCopyWithImpl<$Res>
    implements $TeachingBundleCopyWith<$Res> {
  _$TeachingBundleCopyWithImpl(this._self, this._then);

  final TeachingBundle _self;
  final $Res Function(TeachingBundle) _then;

/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? related = freezed,Object? contrast = freezed,}) {
  return _then(_self.copyWith(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as Teaching,related: freezed == related ? _self.related : related // ignore: cast_nullable_to_non_nullable
as Teaching?,contrast: freezed == contrast ? _self.contrast : contrast // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}
/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res> get primary {
  
  return $TeachingCopyWith<$Res>(_self.primary, (value) {
    return _then(_self.copyWith(primary: value));
  });
}/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get related {
    if (_self.related == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.related!, (value) {
    return _then(_self.copyWith(related: value));
  });
}/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get contrast {
    if (_self.contrast == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.contrast!, (value) {
    return _then(_self.copyWith(contrast: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeachingBundle].
extension TeachingBundlePatterns on TeachingBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeachingBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeachingBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeachingBundle value)  $default,){
final _that = this;
switch (_that) {
case _TeachingBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeachingBundle value)?  $default,){
final _that = this;
switch (_that) {
case _TeachingBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Teaching primary,  Teaching? related,  Teaching? contrast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeachingBundle() when $default != null:
return $default(_that.primary,_that.related,_that.contrast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Teaching primary,  Teaching? related,  Teaching? contrast)  $default,) {final _that = this;
switch (_that) {
case _TeachingBundle():
return $default(_that.primary,_that.related,_that.contrast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Teaching primary,  Teaching? related,  Teaching? contrast)?  $default,) {final _that = this;
switch (_that) {
case _TeachingBundle() when $default != null:
return $default(_that.primary,_that.related,_that.contrast);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TeachingBundle implements TeachingBundle {
  const _TeachingBundle({required this.primary, this.related, this.contrast});
  factory _TeachingBundle.fromJson(Map<String, dynamic> json) => _$TeachingBundleFromJson(json);

@override final  Teaching primary;
@override final  Teaching? related;
@override final  Teaching? contrast;

/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeachingBundleCopyWith<_TeachingBundle> get copyWith => __$TeachingBundleCopyWithImpl<_TeachingBundle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeachingBundleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeachingBundle&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.related, related) || other.related == related)&&(identical(other.contrast, contrast) || other.contrast == contrast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary,related,contrast);

@override
String toString() {
  return 'TeachingBundle(primary: $primary, related: $related, contrast: $contrast)';
}


}

/// @nodoc
abstract mixin class _$TeachingBundleCopyWith<$Res> implements $TeachingBundleCopyWith<$Res> {
  factory _$TeachingBundleCopyWith(_TeachingBundle value, $Res Function(_TeachingBundle) _then) = __$TeachingBundleCopyWithImpl;
@override @useResult
$Res call({
 Teaching primary, Teaching? related, Teaching? contrast
});


@override $TeachingCopyWith<$Res> get primary;@override $TeachingCopyWith<$Res>? get related;@override $TeachingCopyWith<$Res>? get contrast;

}
/// @nodoc
class __$TeachingBundleCopyWithImpl<$Res>
    implements _$TeachingBundleCopyWith<$Res> {
  __$TeachingBundleCopyWithImpl(this._self, this._then);

  final _TeachingBundle _self;
  final $Res Function(_TeachingBundle) _then;

/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? related = freezed,Object? contrast = freezed,}) {
  return _then(_TeachingBundle(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as Teaching,related: freezed == related ? _self.related : related // ignore: cast_nullable_to_non_nullable
as Teaching?,contrast: freezed == contrast ? _self.contrast : contrast // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}

/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res> get primary {
  
  return $TeachingCopyWith<$Res>(_self.primary, (value) {
    return _then(_self.copyWith(primary: value));
  });
}/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get related {
    if (_self.related == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.related!, (value) {
    return _then(_self.copyWith(related: value));
  });
}/// Create a copy of TeachingBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingCopyWith<$Res>? get contrast {
    if (_self.contrast == null) {
    return null;
  }

  return $TeachingCopyWith<$Res>(_self.contrast!, (value) {
    return _then(_self.copyWith(contrast: value));
  });
}
}

// dart format on
