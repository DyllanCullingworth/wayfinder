// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teaching.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Teaching {

 String get id;@JsonKey(name: 'source_id') String get sourceId; String get slug; String? get title; String get content;@JsonKey(name: 'content_type') ContentType get contentType; String get interpretation;@JsonKey(name: 'reflection_question') String get reflectionQuestion;@JsonKey(name: 'practice_prompt') String get practicePrompt;@JsonKey(name: 'length_label') LengthLabel get lengthLabel;@JsonKey(name: 'difficulty_level') DifficultyLevel get difficultyLevel;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'public_domain_confidence') String get publicDomainConfidence;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt; Source? get source; List<Tag> get tags;
/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeachingCopyWith<Teaching> get copyWith => _$TeachingCopyWithImpl<Teaching>(this as Teaching, _$identity);

  /// Serializes this Teaching to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Teaching&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.interpretation, interpretation) || other.interpretation == interpretation)&&(identical(other.reflectionQuestion, reflectionQuestion) || other.reflectionQuestion == reflectionQuestion)&&(identical(other.practicePrompt, practicePrompt) || other.practicePrompt == practicePrompt)&&(identical(other.lengthLabel, lengthLabel) || other.lengthLabel == lengthLabel)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.publicDomainConfidence, publicDomainConfidence) || other.publicDomainConfidence == publicDomainConfidence)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourceId,slug,title,content,contentType,interpretation,reflectionQuestion,practicePrompt,lengthLabel,difficultyLevel,isActive,publicDomainConfidence,createdAt,updatedAt,source,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'Teaching(id: $id, sourceId: $sourceId, slug: $slug, title: $title, content: $content, contentType: $contentType, interpretation: $interpretation, reflectionQuestion: $reflectionQuestion, practicePrompt: $practicePrompt, lengthLabel: $lengthLabel, difficultyLevel: $difficultyLevel, isActive: $isActive, publicDomainConfidence: $publicDomainConfidence, createdAt: $createdAt, updatedAt: $updatedAt, source: $source, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $TeachingCopyWith<$Res>  {
  factory $TeachingCopyWith(Teaching value, $Res Function(Teaching) _then) = _$TeachingCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'source_id') String sourceId, String slug, String? title, String content,@JsonKey(name: 'content_type') ContentType contentType, String interpretation,@JsonKey(name: 'reflection_question') String reflectionQuestion,@JsonKey(name: 'practice_prompt') String practicePrompt,@JsonKey(name: 'length_label') LengthLabel lengthLabel,@JsonKey(name: 'difficulty_level') DifficultyLevel difficultyLevel,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'public_domain_confidence') String publicDomainConfidence,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt, Source? source, List<Tag> tags
});


$SourceCopyWith<$Res>? get source;

}
/// @nodoc
class _$TeachingCopyWithImpl<$Res>
    implements $TeachingCopyWith<$Res> {
  _$TeachingCopyWithImpl(this._self, this._then);

  final Teaching _self;
  final $Res Function(Teaching) _then;

/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sourceId = null,Object? slug = null,Object? title = freezed,Object? content = null,Object? contentType = null,Object? interpretation = null,Object? reflectionQuestion = null,Object? practicePrompt = null,Object? lengthLabel = null,Object? difficultyLevel = null,Object? isActive = null,Object? publicDomainConfidence = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? source = freezed,Object? tags = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as ContentType,interpretation: null == interpretation ? _self.interpretation : interpretation // ignore: cast_nullable_to_non_nullable
as String,reflectionQuestion: null == reflectionQuestion ? _self.reflectionQuestion : reflectionQuestion // ignore: cast_nullable_to_non_nullable
as String,practicePrompt: null == practicePrompt ? _self.practicePrompt : practicePrompt // ignore: cast_nullable_to_non_nullable
as String,lengthLabel: null == lengthLabel ? _self.lengthLabel : lengthLabel // ignore: cast_nullable_to_non_nullable
as LengthLabel,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,publicDomainConfidence: null == publicDomainConfidence ? _self.publicDomainConfidence : publicDomainConfidence // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}
/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [Teaching].
extension TeachingPatterns on Teaching {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Teaching value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Teaching() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Teaching value)  $default,){
final _that = this;
switch (_that) {
case _Teaching():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Teaching value)?  $default,){
final _that = this;
switch (_that) {
case _Teaching() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'source_id')  String sourceId,  String slug,  String? title,  String content, @JsonKey(name: 'content_type')  ContentType contentType,  String interpretation, @JsonKey(name: 'reflection_question')  String reflectionQuestion, @JsonKey(name: 'practice_prompt')  String practicePrompt, @JsonKey(name: 'length_label')  LengthLabel lengthLabel, @JsonKey(name: 'difficulty_level')  DifficultyLevel difficultyLevel, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'public_domain_confidence')  String publicDomainConfidence, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  Source? source,  List<Tag> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Teaching() when $default != null:
return $default(_that.id,_that.sourceId,_that.slug,_that.title,_that.content,_that.contentType,_that.interpretation,_that.reflectionQuestion,_that.practicePrompt,_that.lengthLabel,_that.difficultyLevel,_that.isActive,_that.publicDomainConfidence,_that.createdAt,_that.updatedAt,_that.source,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'source_id')  String sourceId,  String slug,  String? title,  String content, @JsonKey(name: 'content_type')  ContentType contentType,  String interpretation, @JsonKey(name: 'reflection_question')  String reflectionQuestion, @JsonKey(name: 'practice_prompt')  String practicePrompt, @JsonKey(name: 'length_label')  LengthLabel lengthLabel, @JsonKey(name: 'difficulty_level')  DifficultyLevel difficultyLevel, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'public_domain_confidence')  String publicDomainConfidence, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  Source? source,  List<Tag> tags)  $default,) {final _that = this;
switch (_that) {
case _Teaching():
return $default(_that.id,_that.sourceId,_that.slug,_that.title,_that.content,_that.contentType,_that.interpretation,_that.reflectionQuestion,_that.practicePrompt,_that.lengthLabel,_that.difficultyLevel,_that.isActive,_that.publicDomainConfidence,_that.createdAt,_that.updatedAt,_that.source,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'source_id')  String sourceId,  String slug,  String? title,  String content, @JsonKey(name: 'content_type')  ContentType contentType,  String interpretation, @JsonKey(name: 'reflection_question')  String reflectionQuestion, @JsonKey(name: 'practice_prompt')  String practicePrompt, @JsonKey(name: 'length_label')  LengthLabel lengthLabel, @JsonKey(name: 'difficulty_level')  DifficultyLevel difficultyLevel, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'public_domain_confidence')  String publicDomainConfidence, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt,  Source? source,  List<Tag> tags)?  $default,) {final _that = this;
switch (_that) {
case _Teaching() when $default != null:
return $default(_that.id,_that.sourceId,_that.slug,_that.title,_that.content,_that.contentType,_that.interpretation,_that.reflectionQuestion,_that.practicePrompt,_that.lengthLabel,_that.difficultyLevel,_that.isActive,_that.publicDomainConfidence,_that.createdAt,_that.updatedAt,_that.source,_that.tags);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Teaching implements Teaching {
  const _Teaching({required this.id, @JsonKey(name: 'source_id') required this.sourceId, required this.slug, this.title, required this.content, @JsonKey(name: 'content_type') required this.contentType, required this.interpretation, @JsonKey(name: 'reflection_question') required this.reflectionQuestion, @JsonKey(name: 'practice_prompt') required this.practicePrompt, @JsonKey(name: 'length_label') required this.lengthLabel, @JsonKey(name: 'difficulty_level') required this.difficultyLevel, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'public_domain_confidence') this.publicDomainConfidence = 'high', @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, this.source, final  List<Tag> tags = const <Tag>[]}): _tags = tags;
  factory _Teaching.fromJson(Map<String, dynamic> json) => _$TeachingFromJson(json);

@override final  String id;
@override@JsonKey(name: 'source_id') final  String sourceId;
@override final  String slug;
@override final  String? title;
@override final  String content;
@override@JsonKey(name: 'content_type') final  ContentType contentType;
@override final  String interpretation;
@override@JsonKey(name: 'reflection_question') final  String reflectionQuestion;
@override@JsonKey(name: 'practice_prompt') final  String practicePrompt;
@override@JsonKey(name: 'length_label') final  LengthLabel lengthLabel;
@override@JsonKey(name: 'difficulty_level') final  DifficultyLevel difficultyLevel;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'public_domain_confidence') final  String publicDomainConfidence;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override final  Source? source;
 final  List<Tag> _tags;
@override@JsonKey() List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeachingCopyWith<_Teaching> get copyWith => __$TeachingCopyWithImpl<_Teaching>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeachingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Teaching&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.interpretation, interpretation) || other.interpretation == interpretation)&&(identical(other.reflectionQuestion, reflectionQuestion) || other.reflectionQuestion == reflectionQuestion)&&(identical(other.practicePrompt, practicePrompt) || other.practicePrompt == practicePrompt)&&(identical(other.lengthLabel, lengthLabel) || other.lengthLabel == lengthLabel)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.publicDomainConfidence, publicDomainConfidence) || other.publicDomainConfidence == publicDomainConfidence)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourceId,slug,title,content,contentType,interpretation,reflectionQuestion,practicePrompt,lengthLabel,difficultyLevel,isActive,publicDomainConfidence,createdAt,updatedAt,source,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Teaching(id: $id, sourceId: $sourceId, slug: $slug, title: $title, content: $content, contentType: $contentType, interpretation: $interpretation, reflectionQuestion: $reflectionQuestion, practicePrompt: $practicePrompt, lengthLabel: $lengthLabel, difficultyLevel: $difficultyLevel, isActive: $isActive, publicDomainConfidence: $publicDomainConfidence, createdAt: $createdAt, updatedAt: $updatedAt, source: $source, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$TeachingCopyWith<$Res> implements $TeachingCopyWith<$Res> {
  factory _$TeachingCopyWith(_Teaching value, $Res Function(_Teaching) _then) = __$TeachingCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'source_id') String sourceId, String slug, String? title, String content,@JsonKey(name: 'content_type') ContentType contentType, String interpretation,@JsonKey(name: 'reflection_question') String reflectionQuestion,@JsonKey(name: 'practice_prompt') String practicePrompt,@JsonKey(name: 'length_label') LengthLabel lengthLabel,@JsonKey(name: 'difficulty_level') DifficultyLevel difficultyLevel,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'public_domain_confidence') String publicDomainConfidence,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt, Source? source, List<Tag> tags
});


@override $SourceCopyWith<$Res>? get source;

}
/// @nodoc
class __$TeachingCopyWithImpl<$Res>
    implements _$TeachingCopyWith<$Res> {
  __$TeachingCopyWithImpl(this._self, this._then);

  final _Teaching _self;
  final $Res Function(_Teaching) _then;

/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sourceId = null,Object? slug = null,Object? title = freezed,Object? content = null,Object? contentType = null,Object? interpretation = null,Object? reflectionQuestion = null,Object? practicePrompt = null,Object? lengthLabel = null,Object? difficultyLevel = null,Object? isActive = null,Object? publicDomainConfidence = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? source = freezed,Object? tags = null,}) {
  return _then(_Teaching(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as ContentType,interpretation: null == interpretation ? _self.interpretation : interpretation // ignore: cast_nullable_to_non_nullable
as String,reflectionQuestion: null == reflectionQuestion ? _self.reflectionQuestion : reflectionQuestion // ignore: cast_nullable_to_non_nullable
as String,practicePrompt: null == practicePrompt ? _self.practicePrompt : practicePrompt // ignore: cast_nullable_to_non_nullable
as String,lengthLabel: null == lengthLabel ? _self.lengthLabel : lengthLabel // ignore: cast_nullable_to_non_nullable
as LengthLabel,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,publicDomainConfidence: null == publicDomainConfidence ? _self.publicDomainConfidence : publicDomainConfidence // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}

/// Create a copy of Teaching
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
