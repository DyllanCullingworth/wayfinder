// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Source {

 String get id; String get slug; String get name; String? get author;@JsonKey(name: 'work_title') String? get workTitle; String? get description; String? get tradition;@JsonKey(name: 'is_public_domain') bool get isPublicDomain;@JsonKey(name: 'source_url') String? get sourceUrl;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of Source
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceCopyWith<Source> get copyWith => _$SourceCopyWithImpl<Source>(this as Source, _$identity);

  /// Serializes this Source to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Source&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.author, author) || other.author == author)&&(identical(other.workTitle, workTitle) || other.workTitle == workTitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.tradition, tradition) || other.tradition == tradition)&&(identical(other.isPublicDomain, isPublicDomain) || other.isPublicDomain == isPublicDomain)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,author,workTitle,description,tradition,isPublicDomain,sourceUrl,createdAt);

@override
String toString() {
  return 'Source(id: $id, slug: $slug, name: $name, author: $author, workTitle: $workTitle, description: $description, tradition: $tradition, isPublicDomain: $isPublicDomain, sourceUrl: $sourceUrl, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SourceCopyWith<$Res>  {
  factory $SourceCopyWith(Source value, $Res Function(Source) _then) = _$SourceCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name, String? author,@JsonKey(name: 'work_title') String? workTitle, String? description, String? tradition,@JsonKey(name: 'is_public_domain') bool isPublicDomain,@JsonKey(name: 'source_url') String? sourceUrl,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$SourceCopyWithImpl<$Res>
    implements $SourceCopyWith<$Res> {
  _$SourceCopyWithImpl(this._self, this._then);

  final Source _self;
  final $Res Function(Source) _then;

/// Create a copy of Source
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? author = freezed,Object? workTitle = freezed,Object? description = freezed,Object? tradition = freezed,Object? isPublicDomain = null,Object? sourceUrl = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,workTitle: freezed == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tradition: freezed == tradition ? _self.tradition : tradition // ignore: cast_nullable_to_non_nullable
as String?,isPublicDomain: null == isPublicDomain ? _self.isPublicDomain : isPublicDomain // ignore: cast_nullable_to_non_nullable
as bool,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Source].
extension SourcePatterns on Source {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Source value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Source() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Source value)  $default,){
final _that = this;
switch (_that) {
case _Source():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Source value)?  $default,){
final _that = this;
switch (_that) {
case _Source() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String? author, @JsonKey(name: 'work_title')  String? workTitle,  String? description,  String? tradition, @JsonKey(name: 'is_public_domain')  bool isPublicDomain, @JsonKey(name: 'source_url')  String? sourceUrl, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Source() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.author,_that.workTitle,_that.description,_that.tradition,_that.isPublicDomain,_that.sourceUrl,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String? author, @JsonKey(name: 'work_title')  String? workTitle,  String? description,  String? tradition, @JsonKey(name: 'is_public_domain')  bool isPublicDomain, @JsonKey(name: 'source_url')  String? sourceUrl, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Source():
return $default(_that.id,_that.slug,_that.name,_that.author,_that.workTitle,_that.description,_that.tradition,_that.isPublicDomain,_that.sourceUrl,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name,  String? author, @JsonKey(name: 'work_title')  String? workTitle,  String? description,  String? tradition, @JsonKey(name: 'is_public_domain')  bool isPublicDomain, @JsonKey(name: 'source_url')  String? sourceUrl, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Source() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.author,_that.workTitle,_that.description,_that.tradition,_that.isPublicDomain,_that.sourceUrl,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Source implements Source {
  const _Source({required this.id, required this.slug, required this.name, this.author, @JsonKey(name: 'work_title') this.workTitle, this.description, this.tradition, @JsonKey(name: 'is_public_domain') this.isPublicDomain = true, @JsonKey(name: 'source_url') this.sourceUrl, @JsonKey(name: 'created_at') this.createdAt});
  factory _Source.fromJson(Map<String, dynamic> json) => _$SourceFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;
@override final  String? author;
@override@JsonKey(name: 'work_title') final  String? workTitle;
@override final  String? description;
@override final  String? tradition;
@override@JsonKey(name: 'is_public_domain') final  bool isPublicDomain;
@override@JsonKey(name: 'source_url') final  String? sourceUrl;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of Source
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceCopyWith<_Source> get copyWith => __$SourceCopyWithImpl<_Source>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Source&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.author, author) || other.author == author)&&(identical(other.workTitle, workTitle) || other.workTitle == workTitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.tradition, tradition) || other.tradition == tradition)&&(identical(other.isPublicDomain, isPublicDomain) || other.isPublicDomain == isPublicDomain)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,name,author,workTitle,description,tradition,isPublicDomain,sourceUrl,createdAt);

@override
String toString() {
  return 'Source(id: $id, slug: $slug, name: $name, author: $author, workTitle: $workTitle, description: $description, tradition: $tradition, isPublicDomain: $isPublicDomain, sourceUrl: $sourceUrl, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SourceCopyWith<$Res> implements $SourceCopyWith<$Res> {
  factory _$SourceCopyWith(_Source value, $Res Function(_Source) _then) = __$SourceCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name, String? author,@JsonKey(name: 'work_title') String? workTitle, String? description, String? tradition,@JsonKey(name: 'is_public_domain') bool isPublicDomain,@JsonKey(name: 'source_url') String? sourceUrl,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$SourceCopyWithImpl<$Res>
    implements _$SourceCopyWith<$Res> {
  __$SourceCopyWithImpl(this._self, this._then);

  final _Source _self;
  final $Res Function(_Source) _then;

/// Create a copy of Source
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? author = freezed,Object? workTitle = freezed,Object? description = freezed,Object? tradition = freezed,Object? isPublicDomain = null,Object? sourceUrl = freezed,Object? createdAt = freezed,}) {
  return _then(_Source(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,workTitle: freezed == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tradition: freezed == tradition ? _self.tradition : tradition // ignore: cast_nullable_to_non_nullable
as String?,isPublicDomain: null == isPublicDomain ? _self.isPublicDomain : isPublicDomain // ignore: cast_nullable_to_non_nullable
as bool,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
