// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_relationship.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeachingRelationship _$TeachingRelationshipFromJson(
  Map<String, dynamic> json,
) => _TeachingRelationship(
  id: json['id'] as String,
  fromTeachingId: json['from_teaching_id'] as String,
  toTeachingId: json['to_teaching_id'] as String,
  relationshipType: $enumDecode(
    _$RelationshipTypeEnumMap,
    json['relationship_type'],
  ),
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  teaching: json['teaching'] == null
      ? null
      : Teaching.fromJson(json['teaching'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TeachingRelationshipToJson(
  _TeachingRelationship instance,
) => <String, dynamic>{
  'id': instance.id,
  'from_teaching_id': instance.fromTeachingId,
  'to_teaching_id': instance.toTeachingId,
  'relationship_type': _$RelationshipTypeEnumMap[instance.relationshipType]!,
  'sort_order': instance.sortOrder,
  'created_at': instance.createdAt?.toIso8601String(),
  'teaching': instance.teaching?.toJson(),
};

const _$RelationshipTypeEnumMap = {
  RelationshipType.related: 'related',
  RelationshipType.contrast: 'contrast',
  RelationshipType.deeper: 'deeper',
  RelationshipType.sameTheme: 'same_theme',
  RelationshipType.sameMood: 'same_mood',
};
