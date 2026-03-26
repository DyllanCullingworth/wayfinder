// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teaching_relationship.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeachingRelationship {

 String get id;@JsonKey(name: 'from_teaching_id') String get fromTeachingId;@JsonKey(name: 'to_teaching_id') String get toTeachingId;@JsonKey(name: 'relationship_type') RelationshipType get relationshipType;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'created_at') DateTime? get createdAt; Teaching? get teaching;
/// Create a copy of TeachingRelationship
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeachingRelationshipCopyWith<TeachingRelationship> get copyWith => _$TeachingRelationshipCopyWithImpl<TeachingRelationship>(this as TeachingRelationship, _$identity);

  /// Serializes this TeachingRelationship to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeachingRelationship&&(identical(other.id, id) || other.id == id)&&(identical(other.fromTeachingId, fromTeachingId) || other.fromTeachingId == fromTeachingId)&&(identical(other.toTeachingId, toTeachingId) || other.toTeachingId == toTeachingId)&&(identical(other.relationshipType, relationshipType) || other.relationshipType == relationshipType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fromTeachingId,toTeachingId,relationshipType,sortOrder,createdAt,teaching);

@override
String toString() {
  return 'TeachingRelationship(id: $id, fromTeachingId: $fromTeachingId, toTeachingId: $toTeachingId, relationshipType: $relationshipType, sortOrder: $sortOrder, createdAt: $createdAt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class $TeachingRelationshipCopyWith<$Res>  {
  factory $TeachingRelationshipCopyWith(TeachingRelationship value, $Res Function(TeachingRelationship) _then) = _$TeachingRelationshipCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'from_teaching_id') String fromTeachingId,@JsonKey(name: 'to_teaching_id') String toTeachingId,@JsonKey(name: 'relationship_type') RelationshipType relationshipType,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'created_at') DateTime? createdAt, Teaching? teaching
});


$TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class _$TeachingRelationshipCopyWithImpl<$Res>
    implements $TeachingRelationshipCopyWith<$Res> {
  _$TeachingRelationshipCopyWithImpl(this._self, this._then);

  final TeachingRelationship _self;
  final $Res Function(TeachingRelationship) _then;

/// Create a copy of TeachingRelationship
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fromTeachingId = null,Object? toTeachingId = null,Object? relationshipType = null,Object? sortOrder = null,Object? createdAt = freezed,Object? teaching = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromTeachingId: null == fromTeachingId ? _self.fromTeachingId : fromTeachingId // ignore: cast_nullable_to_non_nullable
as String,toTeachingId: null == toTeachingId ? _self.toTeachingId : toTeachingId // ignore: cast_nullable_to_non_nullable
as String,relationshipType: null == relationshipType ? _self.relationshipType : relationshipType // ignore: cast_nullable_to_non_nullable
as RelationshipType,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}
/// Create a copy of TeachingRelationship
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


/// Adds pattern-matching-related methods to [TeachingRelationship].
extension TeachingRelationshipPatterns on TeachingRelationship {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeachingRelationship value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeachingRelationship() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeachingRelationship value)  $default,){
final _that = this;
switch (_that) {
case _TeachingRelationship():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeachingRelationship value)?  $default,){
final _that = this;
switch (_that) {
case _TeachingRelationship() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'from_teaching_id')  String fromTeachingId, @JsonKey(name: 'to_teaching_id')  String toTeachingId, @JsonKey(name: 'relationship_type')  RelationshipType relationshipType, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeachingRelationship() when $default != null:
return $default(_that.id,_that.fromTeachingId,_that.toTeachingId,_that.relationshipType,_that.sortOrder,_that.createdAt,_that.teaching);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'from_teaching_id')  String fromTeachingId, @JsonKey(name: 'to_teaching_id')  String toTeachingId, @JsonKey(name: 'relationship_type')  RelationshipType relationshipType, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)  $default,) {final _that = this;
switch (_that) {
case _TeachingRelationship():
return $default(_that.id,_that.fromTeachingId,_that.toTeachingId,_that.relationshipType,_that.sortOrder,_that.createdAt,_that.teaching);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'from_teaching_id')  String fromTeachingId, @JsonKey(name: 'to_teaching_id')  String toTeachingId, @JsonKey(name: 'relationship_type')  RelationshipType relationshipType, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  DateTime? createdAt,  Teaching? teaching)?  $default,) {final _that = this;
switch (_that) {
case _TeachingRelationship() when $default != null:
return $default(_that.id,_that.fromTeachingId,_that.toTeachingId,_that.relationshipType,_that.sortOrder,_that.createdAt,_that.teaching);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TeachingRelationship implements TeachingRelationship {
  const _TeachingRelationship({required this.id, @JsonKey(name: 'from_teaching_id') required this.fromTeachingId, @JsonKey(name: 'to_teaching_id') required this.toTeachingId, @JsonKey(name: 'relationship_type') required this.relationshipType, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'created_at') this.createdAt, this.teaching});
  factory _TeachingRelationship.fromJson(Map<String, dynamic> json) => _$TeachingRelationshipFromJson(json);

@override final  String id;
@override@JsonKey(name: 'from_teaching_id') final  String fromTeachingId;
@override@JsonKey(name: 'to_teaching_id') final  String toTeachingId;
@override@JsonKey(name: 'relationship_type') final  RelationshipType relationshipType;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override final  Teaching? teaching;

/// Create a copy of TeachingRelationship
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeachingRelationshipCopyWith<_TeachingRelationship> get copyWith => __$TeachingRelationshipCopyWithImpl<_TeachingRelationship>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeachingRelationshipToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeachingRelationship&&(identical(other.id, id) || other.id == id)&&(identical(other.fromTeachingId, fromTeachingId) || other.fromTeachingId == fromTeachingId)&&(identical(other.toTeachingId, toTeachingId) || other.toTeachingId == toTeachingId)&&(identical(other.relationshipType, relationshipType) || other.relationshipType == relationshipType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fromTeachingId,toTeachingId,relationshipType,sortOrder,createdAt,teaching);

@override
String toString() {
  return 'TeachingRelationship(id: $id, fromTeachingId: $fromTeachingId, toTeachingId: $toTeachingId, relationshipType: $relationshipType, sortOrder: $sortOrder, createdAt: $createdAt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class _$TeachingRelationshipCopyWith<$Res> implements $TeachingRelationshipCopyWith<$Res> {
  factory _$TeachingRelationshipCopyWith(_TeachingRelationship value, $Res Function(_TeachingRelationship) _then) = __$TeachingRelationshipCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'from_teaching_id') String fromTeachingId,@JsonKey(name: 'to_teaching_id') String toTeachingId,@JsonKey(name: 'relationship_type') RelationshipType relationshipType,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'created_at') DateTime? createdAt, Teaching? teaching
});


@override $TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class __$TeachingRelationshipCopyWithImpl<$Res>
    implements _$TeachingRelationshipCopyWith<$Res> {
  __$TeachingRelationshipCopyWithImpl(this._self, this._then);

  final _TeachingRelationship _self;
  final $Res Function(_TeachingRelationship) _then;

/// Create a copy of TeachingRelationship
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fromTeachingId = null,Object? toTeachingId = null,Object? relationshipType = null,Object? sortOrder = null,Object? createdAt = freezed,Object? teaching = freezed,}) {
  return _then(_TeachingRelationship(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromTeachingId: null == fromTeachingId ? _self.fromTeachingId : fromTeachingId // ignore: cast_nullable_to_non_nullable
as String,toTeachingId: null == toTeachingId ? _self.toTeachingId : toTeachingId // ignore: cast_nullable_to_non_nullable
as String,relationshipType: null == relationshipType ? _self.relationshipType : relationshipType // ignore: cast_nullable_to_non_nullable
as RelationshipType,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}

/// Create a copy of TeachingRelationship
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
