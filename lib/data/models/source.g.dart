// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Source _$SourceFromJson(Map<String, dynamic> json) => _Source(
  id: json['id'] as String,
  slug: json['slug'] as String,
  name: json['name'] as String,
  author: json['author'] as String?,
  workTitle: json['work_title'] as String?,
  description: json['description'] as String?,
  tradition: json['tradition'] as String?,
  isPublicDomain: json['is_public_domain'] as bool? ?? true,
  sourceUrl: json['source_url'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$SourceToJson(_Source instance) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'name': instance.name,
  'author': instance.author,
  'work_title': instance.workTitle,
  'description': instance.description,
  'tradition': instance.tradition,
  'is_public_domain': instance.isPublicDomain,
  'source_url': instance.sourceUrl,
  'created_at': instance.createdAt?.toIso8601String(),
};
