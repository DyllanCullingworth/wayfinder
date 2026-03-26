// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Teaching _$TeachingFromJson(Map<String, dynamic> json) => _Teaching(
  id: json['id'] as String,
  sourceId: json['source_id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String?,
  content: json['content'] as String,
  contentType: $enumDecode(_$ContentTypeEnumMap, json['content_type']),
  interpretation: json['interpretation'] as String,
  reflectionQuestion: json['reflection_question'] as String,
  practicePrompt: json['practice_prompt'] as String,
  lengthLabel: $enumDecode(_$LengthLabelEnumMap, json['length_label']),
  difficultyLevel: $enumDecode(
    _$DifficultyLevelEnumMap,
    json['difficulty_level'],
  ),
  isActive: json['is_active'] as bool? ?? true,
  publicDomainConfidence: json['public_domain_confidence'] as String? ?? 'high',
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  source: json['source'] == null
      ? null
      : Source.fromJson(json['source'] as Map<String, dynamic>),
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Tag>[],
);

Map<String, dynamic> _$TeachingToJson(_Teaching instance) => <String, dynamic>{
  'id': instance.id,
  'source_id': instance.sourceId,
  'slug': instance.slug,
  'title': instance.title,
  'content': instance.content,
  'content_type': _$ContentTypeEnumMap[instance.contentType]!,
  'interpretation': instance.interpretation,
  'reflection_question': instance.reflectionQuestion,
  'practice_prompt': instance.practicePrompt,
  'length_label': _$LengthLabelEnumMap[instance.lengthLabel]!,
  'difficulty_level': _$DifficultyLevelEnumMap[instance.difficultyLevel]!,
  'is_active': instance.isActive,
  'public_domain_confidence': instance.publicDomainConfidence,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'source': instance.source?.toJson(),
  'tags': instance.tags.map((e) => e.toJson()).toList(),
};

const _$ContentTypeEnumMap = {
  ContentType.quote: 'quote',
  ContentType.passage: 'passage',
  ContentType.story: 'story',
  ContentType.koan: 'koan',
  ContentType.aphorism: 'aphorism',
};

const _$LengthLabelEnumMap = {
  LengthLabel.short: 'short',
  LengthLabel.medium: 'medium',
  LengthLabel.long: 'long',
};

const _$DifficultyLevelEnumMap = {
  DifficultyLevel.gentle: 'gentle',
  DifficultyLevel.moderate: 'moderate',
  DifficultyLevel.challenging: 'challenging',
};
