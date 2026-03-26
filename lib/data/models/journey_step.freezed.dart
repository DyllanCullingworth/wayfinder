// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journey_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JourneyStep {

 String get id;@JsonKey(name: 'journey_id') String get journeyId;@JsonKey(name: 'teaching_id') String get teachingId;@JsonKey(name: 'step_number') int get stepNumber;@JsonKey(name: 'step_title') String? get stepTitle; String? get prompt; Teaching? get teaching;
/// Create a copy of JourneyStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JourneyStepCopyWith<JourneyStep> get copyWith => _$JourneyStepCopyWithImpl<JourneyStep>(this as JourneyStep, _$identity);

  /// Serializes this JourneyStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JourneyStep&&(identical(other.id, id) || other.id == id)&&(identical(other.journeyId, journeyId) || other.journeyId == journeyId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.stepTitle, stepTitle) || other.stepTitle == stepTitle)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,journeyId,teachingId,stepNumber,stepTitle,prompt,teaching);

@override
String toString() {
  return 'JourneyStep(id: $id, journeyId: $journeyId, teachingId: $teachingId, stepNumber: $stepNumber, stepTitle: $stepTitle, prompt: $prompt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class $JourneyStepCopyWith<$Res>  {
  factory $JourneyStepCopyWith(JourneyStep value, $Res Function(JourneyStep) _then) = _$JourneyStepCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'journey_id') String journeyId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'step_number') int stepNumber,@JsonKey(name: 'step_title') String? stepTitle, String? prompt, Teaching? teaching
});


$TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class _$JourneyStepCopyWithImpl<$Res>
    implements $JourneyStepCopyWith<$Res> {
  _$JourneyStepCopyWithImpl(this._self, this._then);

  final JourneyStep _self;
  final $Res Function(JourneyStep) _then;

/// Create a copy of JourneyStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? journeyId = null,Object? teachingId = null,Object? stepNumber = null,Object? stepTitle = freezed,Object? prompt = freezed,Object? teaching = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,journeyId: null == journeyId ? _self.journeyId : journeyId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,stepTitle: freezed == stepTitle ? _self.stepTitle : stepTitle // ignore: cast_nullable_to_non_nullable
as String?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}
/// Create a copy of JourneyStep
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


/// Adds pattern-matching-related methods to [JourneyStep].
extension JourneyStepPatterns on JourneyStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JourneyStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JourneyStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JourneyStep value)  $default,){
final _that = this;
switch (_that) {
case _JourneyStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JourneyStep value)?  $default,){
final _that = this;
switch (_that) {
case _JourneyStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'step_number')  int stepNumber, @JsonKey(name: 'step_title')  String? stepTitle,  String? prompt,  Teaching? teaching)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JourneyStep() when $default != null:
return $default(_that.id,_that.journeyId,_that.teachingId,_that.stepNumber,_that.stepTitle,_that.prompt,_that.teaching);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'step_number')  int stepNumber, @JsonKey(name: 'step_title')  String? stepTitle,  String? prompt,  Teaching? teaching)  $default,) {final _that = this;
switch (_that) {
case _JourneyStep():
return $default(_that.id,_that.journeyId,_that.teachingId,_that.stepNumber,_that.stepTitle,_that.prompt,_that.teaching);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'journey_id')  String journeyId, @JsonKey(name: 'teaching_id')  String teachingId, @JsonKey(name: 'step_number')  int stepNumber, @JsonKey(name: 'step_title')  String? stepTitle,  String? prompt,  Teaching? teaching)?  $default,) {final _that = this;
switch (_that) {
case _JourneyStep() when $default != null:
return $default(_that.id,_that.journeyId,_that.teachingId,_that.stepNumber,_that.stepTitle,_that.prompt,_that.teaching);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _JourneyStep implements JourneyStep {
  const _JourneyStep({required this.id, @JsonKey(name: 'journey_id') required this.journeyId, @JsonKey(name: 'teaching_id') required this.teachingId, @JsonKey(name: 'step_number') required this.stepNumber, @JsonKey(name: 'step_title') this.stepTitle, this.prompt, this.teaching});
  factory _JourneyStep.fromJson(Map<String, dynamic> json) => _$JourneyStepFromJson(json);

@override final  String id;
@override@JsonKey(name: 'journey_id') final  String journeyId;
@override@JsonKey(name: 'teaching_id') final  String teachingId;
@override@JsonKey(name: 'step_number') final  int stepNumber;
@override@JsonKey(name: 'step_title') final  String? stepTitle;
@override final  String? prompt;
@override final  Teaching? teaching;

/// Create a copy of JourneyStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JourneyStepCopyWith<_JourneyStep> get copyWith => __$JourneyStepCopyWithImpl<_JourneyStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JourneyStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JourneyStep&&(identical(other.id, id) || other.id == id)&&(identical(other.journeyId, journeyId) || other.journeyId == journeyId)&&(identical(other.teachingId, teachingId) || other.teachingId == teachingId)&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.stepTitle, stepTitle) || other.stepTitle == stepTitle)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.teaching, teaching) || other.teaching == teaching));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,journeyId,teachingId,stepNumber,stepTitle,prompt,teaching);

@override
String toString() {
  return 'JourneyStep(id: $id, journeyId: $journeyId, teachingId: $teachingId, stepNumber: $stepNumber, stepTitle: $stepTitle, prompt: $prompt, teaching: $teaching)';
}


}

/// @nodoc
abstract mixin class _$JourneyStepCopyWith<$Res> implements $JourneyStepCopyWith<$Res> {
  factory _$JourneyStepCopyWith(_JourneyStep value, $Res Function(_JourneyStep) _then) = __$JourneyStepCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'journey_id') String journeyId,@JsonKey(name: 'teaching_id') String teachingId,@JsonKey(name: 'step_number') int stepNumber,@JsonKey(name: 'step_title') String? stepTitle, String? prompt, Teaching? teaching
});


@override $TeachingCopyWith<$Res>? get teaching;

}
/// @nodoc
class __$JourneyStepCopyWithImpl<$Res>
    implements _$JourneyStepCopyWith<$Res> {
  __$JourneyStepCopyWithImpl(this._self, this._then);

  final _JourneyStep _self;
  final $Res Function(_JourneyStep) _then;

/// Create a copy of JourneyStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? journeyId = null,Object? teachingId = null,Object? stepNumber = null,Object? stepTitle = freezed,Object? prompt = freezed,Object? teaching = freezed,}) {
  return _then(_JourneyStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,journeyId: null == journeyId ? _self.journeyId : journeyId // ignore: cast_nullable_to_non_nullable
as String,teachingId: null == teachingId ? _self.teachingId : teachingId // ignore: cast_nullable_to_non_nullable
as String,stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,stepTitle: freezed == stepTitle ? _self.stepTitle : stepTitle // ignore: cast_nullable_to_non_nullable
as String?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,teaching: freezed == teaching ? _self.teaching : teaching // ignore: cast_nullable_to_non_nullable
as Teaching?,
  ));
}

/// Create a copy of JourneyStep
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
