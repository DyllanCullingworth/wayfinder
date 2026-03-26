// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journey_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JourneyProgress {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'journey_id') String get journeyId;@JsonKey(name: 'current_step') int get currentStep;@JsonKey(name: 'completed_step_count') int get completedStepCount;@JsonKey(name: 'last_teaching_id') String? get lastTeachingId;@JsonKey(name: 'started_at') DateTime? get startedAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of JourneyProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JourneyProgressCopyWith<JourneyProgress> get copyWith => _$JourneyProgressCopyWithImpl<JourneyProgress>(this as JourneyProgress, _$identity);

  /// Serializes this JourneyProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JourneyProgress&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.journeyId, journeyId) || other.journeyId == journeyId)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.completedStepCount, completedStepCount) || other.completedStepCount == completedStepCount)&&(identical(other.lastTeachingId, lastTeachingId) || other.lastTeachingId == lastTeachingId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,journeyId,currentStep,completedStepCount,lastTeachingId,startedAt,completedAt,updatedAt);

@override
String toString() {
  return 'JourneyProgress(id: $id, userId: $userId, journeyId: $journeyId, currentStep: $currentStep, completedStepCount: $completedStepCount, lastTeachingId: $lastTeachingId, startedAt: $startedAt, completedAt: $completedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $JourneyProgressCopyWith<$Res>  {
  factory $JourneyProgressCopyWith(JourneyProgress value, $Res Function(JourneyProgress) _then) = _$JourneyProgressCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'journey_id') String journeyId,@JsonKey(name: 'current_step') int currentStep,@JsonKey(name: 'completed_step_count') int completedStepCount,@JsonKey(name: 'last_teaching_id') String? lastTeachingId,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$JourneyProgressCopyWithImpl<$Res>
    implements $JourneyProgressCopyWith<$Res> {
  _$JourneyProgressCopyWithImpl(this._self, this._then);

  final JourneyProgress _self;
  final $Res Function(JourneyProgress) _then;

/// Create a copy of JourneyProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? journeyId = null,Object? currentStep = null,Object? completedStepCount = null,Object? lastTeachingId = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,journeyId: null == journeyId ? _self.journeyId : journeyId // ignore: cast_nullable_to_non_nullable
as String,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,completedStepCount: null == completedStepCount ? _self.completedStepCount : completedStepCount // ignore: cast_nullable_to_non_nullable
as int,lastTeachingId: freezed == lastTeachingId ? _self.lastTeachingId : lastTeachingId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [JourneyProgress].
extension JourneyProgressPatterns on JourneyProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JourneyProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JourneyProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JourneyProgress value)  $default,){
final _that = this;
switch (_that) {
case _JourneyProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JourneyProgress value)?  $default,){
final _that = this;
switch (_that) {
case _JourneyProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'current_step')  int currentStep, @JsonKey(name: 'completed_step_count')  int completedStepCount, @JsonKey(name: 'last_teaching_id')  String? lastTeachingId, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JourneyProgress() when $default != null:
return $default(_that.id,_that.userId,_that.journeyId,_that.currentStep,_that.completedStepCount,_that.lastTeachingId,_that.startedAt,_that.completedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'current_step')  int currentStep, @JsonKey(name: 'completed_step_count')  int completedStepCount, @JsonKey(name: 'last_teaching_id')  String? lastTeachingId, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _JourneyProgress():
return $default(_that.id,_that.userId,_that.journeyId,_that.currentStep,_that.completedStepCount,_that.lastTeachingId,_that.startedAt,_that.completedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'current_step')  int currentStep, @JsonKey(name: 'completed_step_count')  int completedStepCount, @JsonKey(name: 'last_teaching_id')  String? lastTeachingId, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _JourneyProgress() when $default != null:
return $default(_that.id,_that.userId,_that.journeyId,_that.currentStep,_that.completedStepCount,_that.lastTeachingId,_that.startedAt,_that.completedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JourneyProgress implements JourneyProgress {
  const _JourneyProgress({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'journey_id') required this.journeyId, @JsonKey(name: 'current_step') this.currentStep = 1, @JsonKey(name: 'completed_step_count') this.completedStepCount = 0, @JsonKey(name: 'last_teaching_id') this.lastTeachingId, @JsonKey(name: 'started_at') this.startedAt, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _JourneyProgress.fromJson(Map<String, dynamic> json) => _$JourneyProgressFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'journey_id') final  String journeyId;
@override@JsonKey(name: 'current_step') final  int currentStep;
@override@JsonKey(name: 'completed_step_count') final  int completedStepCount;
@override@JsonKey(name: 'last_teaching_id') final  String? lastTeachingId;
@override@JsonKey(name: 'started_at') final  DateTime? startedAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of JourneyProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JourneyProgressCopyWith<_JourneyProgress> get copyWith => __$JourneyProgressCopyWithImpl<_JourneyProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JourneyProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JourneyProgress&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.journeyId, journeyId) || other.journeyId == journeyId)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.completedStepCount, completedStepCount) || other.completedStepCount == completedStepCount)&&(identical(other.lastTeachingId, lastTeachingId) || other.lastTeachingId == lastTeachingId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,journeyId,currentStep,completedStepCount,lastTeachingId,startedAt,completedAt,updatedAt);

@override
String toString() {
  return 'JourneyProgress(id: $id, userId: $userId, journeyId: $journeyId, currentStep: $currentStep, completedStepCount: $completedStepCount, lastTeachingId: $lastTeachingId, startedAt: $startedAt, completedAt: $completedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$JourneyProgressCopyWith<$Res> implements $JourneyProgressCopyWith<$Res> {
  factory _$JourneyProgressCopyWith(_JourneyProgress value, $Res Function(_JourneyProgress) _then) = __$JourneyProgressCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'journey_id') String journeyId,@JsonKey(name: 'current_step') int currentStep,@JsonKey(name: 'completed_step_count') int completedStepCount,@JsonKey(name: 'last_teaching_id') String? lastTeachingId,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$JourneyProgressCopyWithImpl<$Res>
    implements _$JourneyProgressCopyWith<$Res> {
  __$JourneyProgressCopyWithImpl(this._self, this._then);

  final _JourneyProgress _self;
  final $Res Function(_JourneyProgress) _then;

/// Create a copy of JourneyProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? journeyId = null,Object? currentStep = null,Object? completedStepCount = null,Object? lastTeachingId = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_JourneyProgress(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,journeyId: null == journeyId ? _self.journeyId : journeyId // ignore: cast_nullable_to_non_nullable
as String,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,completedStepCount: null == completedStepCount ? _self.completedStepCount : completedStepCount // ignore: cast_nullable_to_non_nullable
as int,lastTeachingId: freezed == lastTeachingId ? _self.lastTeachingId : lastTeachingId // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
